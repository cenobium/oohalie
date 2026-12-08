'use strict';

// Zero-dependency HTTP service around the CLI, for the Discord bot.
//
//   GET  /health              engine availability + queue depth
//   POST /detect              body: raw .lua/.luau bytes  -> identification JSON
//   POST /deob                body: raw .lua/.luau bytes  -> lift or behaviour trace
//
// Every job runs in its own `node src/node/cli.js` child process: the harness
// keeps per-run state in module scope (protocol nonce, Path2D cache), so two
// jobs in one process would corrupt each other.
//
// Configuration (all optional):
//   PORT                  listen port (default 3000)
//   HOST                  bind address (default 0.0.0.0)
//   DEOB_API_KEY          when set, every request needs `Authorization: Bearer <key>`
//                         or `x-api-key: <key>`
//   DEOB_CONCURRENCY      jobs run at once (default 2)
//   DEOB_QUEUE_MAX        max waiters before 503 (default 32)
//   DEOB_MAX_BYTES        max request body (default 8 MiB)
//   DEOB_JOB_TIMEOUT_MS   hard kill for one job (default 360000)

const http = require('http');
const fs = require('fs');
const os = require('os');
const path = require('path');
const crypto = require('crypto');
const { spawn } = require('child_process');

const detectModule = require('./src/node/detect');

// Minimal .env loader: no dependency, and it never overwrites a variable that
// is already set, so Render's injected values always win. This is what makes
// `.env` (copied from .env.example) work for local runs.
function loadDotEnv(file) {
  if (!fs.existsSync(file)) return;
  for (const line of fs.readFileSync(file, 'utf8').split('\n')) {
    const m = /^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*?)\s*$/.exec(line);
    if (!m || line.trim().startsWith('#')) continue;
    const value = m[2].replace(/^(['"])(.*)\1$/, '$2');
    if (process.env[m[1]] === undefined) process.env[m[1]] = value;
  }
}
loadDotEnv(path.join(__dirname, '.env'));

const CLI = path.join(__dirname, 'src', 'node', 'cli.js');
const PORT = Number(process.env.PORT || 3000);
const HOST = process.env.HOST || '0.0.0.0';
const API_KEY = process.env.DEOB_API_KEY || '';
const CONCURRENCY = Math.max(1, Number(process.env.DEOB_CONCURRENCY || 2));
const QUEUE_MAX = Math.max(0, Number(process.env.DEOB_QUEUE_MAX || 32));
const MAX_BYTES = Math.max(1024, Number(process.env.DEOB_MAX_BYTES || 8 * 1024 * 1024));
const JOB_TIMEOUT_MS = Math.max(10000, Number(process.env.DEOB_JOB_TIMEOUT_MS || 360000));

// ---------------------------------------------------------------------------
// capability probe (also the /health payload)
// ---------------------------------------------------------------------------

function probeEngines() {
  const out = { luau: null, luauAst: null, python: null, nativeCli: null };
  try {
    const harness = require('./src/node/harness');
    try { out.luau = harness.findLuau(); } catch (e) { out.luauError = e.message; }
    try { out.luauAst = harness.luauAst(); } catch (e) { out.luauAstError = e.message; }
  } catch (e) {
    out.harnessError = e.message;
  }
  try {
    out.python = require('./src/node/pyenv').getPythonBin();
  } catch (e) {
    out.pythonError = e.message;
  }
  const exe = process.platform === 'win32' ? 'luraph-deob.exe' : 'luraph-deob';
  const native = path.join(__dirname, 'src', 'native', 'target', 'release', exe);
  if (fs.existsSync(native)) out.nativeCli = native;
  return out;
}

// ---------------------------------------------------------------------------
// job queue
// ---------------------------------------------------------------------------

const queue = [];
let active = 0;

function pump() {
  while (active < CONCURRENCY && queue.length) {
    const job = queue.shift();
    active += 1;
    job.run().then(job.resolve, job.reject).finally(() => {
      active -= 1;
      pump();
    });
  }
}

function enqueue(run) {
  if (queue.length >= QUEUE_MAX) {
    const err = new Error(`busy: ${queue.length} queued, ${active} running`);
    err.statusCode = 503;
    err.retryAfter = 30;
    return Promise.reject(err);
  }
  return new Promise((resolve, reject) => {
    queue.push({ run, resolve, reject });
    pump();
  });
}

// ---------------------------------------------------------------------------
// job execution
// ---------------------------------------------------------------------------

// `--no-devirt` and the generic path both skip writeTrace()'s header, so the
// mode and the detection have to be part of the decision — text alone would
// report every requested trace as a successful lift.
function classify(text, hint = {}) {
  if (text.startsWith('-- Devirtualization unavailable. Runtime trace follows.')) return 'trace';
  if (hint.mode === 'trace' || hint.obfuscator === 'generic') return 'trace';
  if (text.startsWith('-- Intermediate lift; constant rounds remained when it was saved.')) return 'partial';
  if (text.includes('error("devirt:')) return 'partial';
  return 'lifted';
}

const STATS_RE = /(\d+)\s+functions,\s+(\d+)\s+unlifted blocks,\s+(\d+)\s+unstructured jumps/;

function runCli(sourceBuffer, options) {
  const hint = { mode: options.mode, obfuscator: options.obfuscator };
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'deob_http_'));
  const input = path.join(dir, 'input.lua');
  const output = path.join(dir, 'output.luau');
  fs.writeFileSync(input, sourceBuffer);

  const args = [CLI, input, '-o', output,
    '--timeout', String(options.timeout),
    '--budget', String(options.budget)];
  if (options.mode === 'trace') args.push('--no-devirt');
  if (options.best) args.push('--best');

  return new Promise((resolve) => {
    const started = Date.now();
    const child = spawn(process.execPath, args, { stdio: ['ignore', 'pipe', 'pipe'] });
    const chunks = [];
    let killed = false;
    const timer = setTimeout(() => {
      killed = true;
      try { child.kill('SIGKILL'); } catch { /* already gone */ }
    }, JOB_TIMEOUT_MS);

    child.stdout.on('data', b => chunks.push(b));
    child.stderr.on('data', b => chunks.push(b));
    child.on('error', err => chunks.push(Buffer.from(String(err.message))));
    child.on('close', (code) => {
      clearTimeout(timer);
      const diagnostics = Buffer.concat(chunks).toString('utf8');
      let text = null;
      try { text = fs.readFileSync(output, 'utf8'); } catch { /* not written */ }
      fs.rmSync(dir, { recursive: true, force: true });

      if (killed) {
        return resolve({ ok: false, status: 'timeout', diagnostics, durationMs: Date.now() - started });
      }
      if (code !== 0 || text === null) {
        return resolve({ ok: false, status: 'failed', exitCode: code, diagnostics, durationMs: Date.now() - started });
      }
      const stats = STATS_RE.exec(diagnostics);
      resolve({
        ok: true,
        status: classify(text, hint),
        exitCode: code,
        output: text,
        stats: stats ? {
          functions: Number(stats[1]),
          unliftedBlocks: Number(stats[2]),
          unstructuredJumps: Number(stats[3]),
        } : null,
        diagnostics,
        durationMs: Date.now() - started,
      });
    });
  });
}

// ---------------------------------------------------------------------------
// HTTP plumbing
// ---------------------------------------------------------------------------

function readBody(req, limit) {
  return new Promise((resolve, reject) => {
    const parts = [];
    let size = 0;
    req.on('data', (b) => {
      size += b.length;
      if (size > limit) {
        const err = new Error(`body larger than ${limit} bytes`);
        err.statusCode = 413;
        req.destroy();
        return reject(err);
      }
      parts.push(b);
    });
    req.on('end', () => resolve(Buffer.concat(parts)));
    req.on('error', reject);
  });
}

function send(res, statusCode, payload, type = 'application/json; charset=utf-8') {
  const body = type.startsWith('application/json') ? JSON.stringify(payload, null, 2) + '\n' : payload;
  res.writeHead(statusCode, {
    'content-type': type,
    'content-length': Buffer.byteLength(body),
    'cache-control': 'no-store',
    'x-content-type-options': 'nosniff',
  });
  res.end(body);
}

function authorized(req) {
  if (!API_KEY) return true;
  const token = (req.headers.authorization || '').replace(/^Bearer\s+/i, '') || req.headers['x-api-key'] || '';
  const a = Buffer.from(String(token));
  const b = Buffer.from(API_KEY);
  return a.length === b.length && crypto.timingSafeEqual(a, b);
}

// Number(null) is 0 and Number('') is 0, so an absent query parameter used to
// clamp to the minimum: every job silently ran with a 1 s harness budget and a
// 5 s luau timeout, which turned real lifts into budget-aborted traces.
function intFrom(value, fallback, min, max) {
  if (value === null || value === undefined || value === '') return fallback;
  const n = Number(value);
  if (!Number.isFinite(n)) return fallback;
  return Math.min(max, Math.max(min, Math.floor(n)));
}

// Body is either raw script bytes or JSON { source | base64, mode, timeout, budget, best }.
function unpackRequest(raw, contentType, query) {
  const isJson = /^application\/json/i.test(contentType || '');
  let source = raw;
  let opts = {};
  if (isJson) {
    let doc;
    try { doc = JSON.parse(raw.toString('utf8')); } catch {
      const err = new Error('body is not valid JSON');
      err.statusCode = 400;
      throw err;
    }
    if (typeof doc.base64 === 'string') source = Buffer.from(doc.base64, 'base64');
    else if (typeof doc.source === 'string') source = Buffer.from(doc.source, 'latin1');
    else {
      const err = new Error('JSON body needs a "source" (string) or "base64" field');
      err.statusCode = 400;
      throw err;
    }
    opts = doc;
  }
  if (!source.length) {
    const err = new Error('empty body: POST the .lua/.luau bytes or a JSON {source}');
    err.statusCode = 400;
    throw err;
  }
  const mode = String(opts.mode || query.get('mode') || 'auto').toLowerCase();
  return {
    source,
    mode: mode === 'trace' || mode === 'no-devirt' ? 'trace' : 'auto',
    timeout: intFrom(opts.timeout ?? query.get('timeout'), 90, 5, 600),
    budget: intFrom(opts.budget ?? query.get('budget'), 30, 1, 600),
    best: opts.best === true || query.get('best') === '1',
  };
}

async function handle(req, res) {
  const url = new URL(req.url, 'http://localhost');

  if (req.method === 'GET' && (url.pathname === '/health' || url.pathname === '/')) {
    return send(res, 200, {
      ok: true,
      service: 'luraph-v15-fast',
      version: require('./package.json').version,
      engines: probeEngines(),
      queue: { active, waiting: queue.length, concurrency: CONCURRENCY },
    });
  }

  if (req.method === 'GET' && url.pathname === '/version') {
    return send(res, 200, { service: 'luraph-v15-fast', version: require('./package.json').version });
  }

  if (req.method !== 'POST' || (url.pathname !== '/detect' && url.pathname !== '/deob')) {
    return send(res, 404, { ok: false, error: 'routes: GET /health, POST /detect, POST /deob' });
  }

  if (!authorized(req)) return send(res, 401, { ok: false, error: 'unauthorized' });

  let body;
  try {
    body = await readBody(req, MAX_BYTES);
  } catch (err) {
    return send(res, err.statusCode || 400, { ok: false, error: err.message });
  }

  let parsed;
  try {
    parsed = unpackRequest(body, req.headers['content-type'], url.searchParams);
  } catch (err) {
    return send(res, err.statusCode || 400, { ok: false, error: err.message });
  }

  const sourceText = parsed.source.toString('latin1');
  const detection = detectModule.detect(sourceText);
  const identification = {
    obfuscator: detection.plugin.name,
    label: detection.version ? detection.version.label : detection.plugin.label,
    version: detection.version ? detection.version.text : null,
    confidence: Number(detection.confidence.toFixed(2)),
    bytes: parsed.source.length,
    sha256: crypto.createHash('sha256').update(parsed.source).digest('hex'),
  };

  if (url.pathname === '/detect') {
    return send(res, 200, { ok: true, ...identification });
  }

  if (detection.plugin.name === 'luarmor_client') {
    return send(res, 200, {
      ok: false,
      status: 'unsupported',
      error: 'Luarmor whitelist loader: the payload is auth-gated and cannot be devirtualized',
      ...identification,
    });
  }

  let result;
  try {
    result = await enqueue(() => runCli(parsed.source, { ...parsed, obfuscator: identification.obfuscator }));
  } catch (err) {
    const headers = {};
    if (err.retryAfter) headers['retry-after'] = String(err.retryAfter);
    res.writeHead(err.statusCode || 500, { 'content-type': 'application/json; charset=utf-8', ...headers });
    return res.end(JSON.stringify({ ok: false, status: 'busy', error: err.message }) + '\n');
  }

  const wantsText = /^text\/plain/i.test(req.headers.accept || '');
  if (wantsText && result.ok) {
    return send(res, 200, result.output, 'text/plain; charset=utf-8');
  }
  return send(res, result.ok ? 200 : 500, { ...result, ...identification, mode: parsed.mode });
}

const server = http.createServer((req, res) => {
  handle(req, res).catch((err) => {
    if (!res.headersSent) send(res, 500, { ok: false, error: err.message || String(err) });
    else try { res.end(); } catch { /* closed */ }
  });
});

server.requestTimeout = 0; // job duration is bounded by JOB_TIMEOUT_MS
server.headersTimeout = 20000;

if (require.main === module) {
  server.listen(PORT, HOST, () => {
    const engines = probeEngines();
    process.stdout.write(`luraph-v15-fast on http://${HOST}:${PORT}\n`);
    process.stdout.write(`  luau:   ${engines.luau || 'MISSING (' + (engines.luauError || '?') + ')'}\n`);
    process.stdout.write(`  python: ${engines.python || 'MISSING — lifts fall back to behaviour traces (' + (engines.pythonError || '?') + ')'}\n`);
    process.stdout.write(`  auth:   ${API_KEY ? 'bearer token required' : 'open'}\n`);
    if (process.env.RENDER_EXTERNAL_URL) {
      process.stdout.write(`  public: ${process.env.RENDER_EXTERNAL_URL}/health\n`);
    }
  });
}

module.exports = { server, classify, unpackRequest, runCli };
