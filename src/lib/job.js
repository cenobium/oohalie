'use strict';

// One deobfuscation job, shared by server.js and bot.js.
//
// Each job is a separate `node src/node/cli.js` process: the harness keeps the
// protocol nonce and the Path2D replay cache in module scope, so two jobs in
// one process would corrupt each other.

const fs = require('fs');
const os = require('os');
const path = require('path');
const { spawn } = require('child_process');

const CLI = path.join(__dirname, '..', 'node', 'cli.js');
const JOB_TIMEOUT_MS = Math.max(10000, Number(process.env.DEOB_JOB_TIMEOUT_MS || 360000));

const STATS_RE = /(\d+)\s+functions,\s+(\d+)\s+unlifted blocks,\s+(\d+)\s+unstructured jumps/;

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

function runJob(sourceBuffer, options = {}) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'deob_job_'));
  const input = path.join(dir, 'input.lua');
  const output = path.join(dir, 'output.luau');
  fs.writeFileSync(input, sourceBuffer);

  const args = [CLI, input, '-o', output,
    '--timeout', String(options.timeout || 90),
    '--budget', String(options.budget || 30)];
  if (options.mode === 'trace') args.push('--no-devirt');
  if (options.best) args.push('--best');

  const hint = { mode: options.mode, obfuscator: options.obfuscator };
  const deadline = Math.max(10000, Number(options.jobTimeoutMs || JOB_TIMEOUT_MS));

  return new Promise((resolve) => {
    const started = Date.now();
    const child = spawn(process.execPath, args, { stdio: ['ignore', 'pipe', 'pipe'] });
    const chunks = [];
    let killed = false;

    const timer = setTimeout(() => {
      killed = true;
      try { child.kill('SIGKILL'); } catch { /* already gone */ }
    }, deadline);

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

module.exports = { runJob, classify, STATS_RE, CLI, JOB_TIMEOUT_MS };
