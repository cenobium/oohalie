#!/usr/bin/env node
'use strict';

const fs = require('fs');
const os = require('os');
const path = require('path');
const zlib = require('zlib');
const detectModule = require('./detect');
const driver = require('./driver');

// `.txt` is a lifted dump (a memory table pasted into a file), not a loader.
const SUPPORTED_EXTENSIONS = ['.lua', '.luau', '.txt'];
const MB = 1024 * 1024;
// above this, write a .gz next to the result so it can still be sent
const SHARE_LIMIT = 8 * MB;
const PKG = require('../../package.json');

// A non-numeric option value used to become NaN, which silently disabled the
// wall-clock and stall timers in harness._communicate (a runaway script then
// hung the worker forever). Reject it instead.
function intArg(flag, raw, fallback) {
  if (raw === undefined) throw new Error(`${flag} needs a value, got nothing`);
  const n = Number(raw);
  if (!Number.isFinite(n) || !Number.isInteger(n) || n <= 0) {
    throw new Error(`${flag} needs a positive integer, got '${raw}'`);
  }
  return n;
}

// --max-output takes megabytes and may be fractional, so a small run can be
// capped too ('--max-output 0.05' keeps 50 KB). 0 means no cap.
function mbArg(flag, raw) {
  if (raw === undefined) throw new Error(`${flag} needs a value, got nothing`);
  const n = Number(raw);
  if (!Number.isFinite(n) || n < 0) {
    throw new Error(`${flag} needs a number of megabytes, got '${raw}'`);
  }
  return n;
}

function parseArgs(argv) {
  const args = {
    inputs: [],
    output: null,
    maxOutput: 0,
    detect: false,
    plugin: null,
    noDevirt: false,
    noHooks: false,
    noFold: false,
    debug: false,
    strings: false,
    keepHarness: false,
    keepPreamble: false,
    timeout: 90,
    budget: 30,
    maxRuns: 12,
    devirtRounds: 200,
    executor: 'Wave',
    inputText: null,
  };

  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === '--detect') { args.detect = true; }
    else if (a === '--plugin') { args.plugin = argv[++i]; }
    else if (a === '--no-devirt') { args.noDevirt = true; }
    else if (a === '--no-hooks') { args.noHooks = true; }
    else if (a === '--no-fold') { args.noFold = true; }
    else if (a === '--debug') { args.debug = true; }
    else if (a === '--strings') { args.strings = true; }
    else if (a === '--keep-harness') { args.keepHarness = true; }
    else if (a === '--keep-preamble') { args.keepPreamble = true; }
    else if (a === '--best') { args.best = true; }
    else if (a === '--json') { args.json = true; }
    else if (a === '--version') { args.version = true; }
    else if (a === '--help' || a === '-h') { args.help = true; }
    else if (a === '-o' || a === '--output') { args.output = argv[++i]; }
    else if (a === '--timeout') { args.timeout = intArg('--timeout', argv[++i], 90); }
    else if (a === '--prelude-file') { args.preludeFile = argv[++i]; }
    else if (a === '--budget') { args.budget = intArg('--budget', argv[++i], 30); }
    else if (a === '--max-output') { args.maxOutput = mbArg('--max-output', argv[++i]); }
    else if (a === '--max-runs') { args.maxRuns = intArg('--max-runs', argv[++i], 12); }
    else if (a === '--devirt-rounds') { args.devirtRounds = intArg('--devirt-rounds', argv[++i], 200); }
    else if (a === '--executor') { args.executor = argv[++i]; }
    else if (a === '--input-text') { args.inputText = argv[++i]; }
    else if (a === '--cfg-json') {
      let spec = argv[++i];
      if (spec.startsWith('@')) spec = fs.readFileSync(spec.slice(1), 'utf8');
      args.cfgJson = JSON.parse(spec);
    }
    else if (!a.startsWith('-')) { args.inputs.push(a); }
  }

  return args;
}

class Job {
  constructor(inputPath, source, args, tracePath, debug, obfuscator = '') {
    this.input = inputPath;
    this.source = source;
    this.sourcePath = inputPath;
    this.args = args;
    this.tracePath = tracePath;
    this.debug = debug;
    this.obfuscator = obfuscator;
  }

  get base() {
    return this.tracePath.replace(/\.(deobf\.luau|luau)$/, '');
  }

  path(suffix) {
    return this.base + suffix;
  }

  write(p, text, encoding = 'utf8') {
    fs.writeFileSync(p, text, { encoding });
    return p;
  }
}

function collectInputFiles(rawPaths) {
  const files = [];
  const seen = new Set();

  for (const raw of rawPaths) {
    const abs = path.resolve(raw);
    if (!fs.existsSync(abs)) {
      process.stderr.write(`[!] path not found, skipping: ${raw}\n`);
      continue;
    }
    const stat = fs.statSync(abs);
    if (stat.isDirectory()) {
      const entries = fs.readdirSync(abs, { withFileTypes: true });
      for (const entry of entries) {
        if (entry.isFile() && SUPPORTED_EXTENSIONS.includes(path.extname(entry.name).toLowerCase())) {
          const filePath = path.join(abs, entry.name);
          if (!seen.has(filePath)) {
            seen.add(filePath);
            files.push(filePath);
          }
        }
      }
    } else if (stat.isFile()) {
      const ext = path.extname(abs).toLowerCase();
      if (!SUPPORTED_EXTENSIONS.includes(ext)) {
        process.stderr.write(`[!] unsupported extension for ${raw} (expected ${SUPPORTED_EXTENSIONS.join(', ')})\n`);
        continue;
      }
      if (!seen.has(abs)) {
        seen.add(abs);
        files.push(abs);
      }
    }
  }

  return files;
}

async function processFile(absInput, args) {
  const source = fs.readFileSync(absInput, 'latin1');
  let plugin, confidence;
  if (args.plugin) {
    plugin = detectModule.byName(args.plugin);
    confidence = 1.0;
  } else {
    ({ plugin, confidence } = detectModule.detect(source));
  }

  const version = args.plugin ? null : detectModule.headerVersion(source);
  process.stderr.write(`[*] obfuscator: ${version ? version.label : plugin.label} (detected, ${confidence.toFixed(2)})\n`);
  if (plugin.name === 'luarmor_client') {
    throw new Error('Luarmor whitelist loader detected. This CLI supports detection of this format.');
  }

  const outdir = path.join(path.dirname(absInput), 'output');
  const tracename = path.basename(absInput).replace(/(\.luau?|\.txt)?$/, '.deobf.luau');
  const final = args.output || path.join(outdir, path.basename(absInput));
  if (sameFile(final, absInput)) throw new Error('output path points to the input file');
  const workdir = fs.mkdtempSync(path.join(os.tmpdir(), 'deobf_node_'));
  const job = new Job(absInput, source, args, path.join(workdir, tracename), args.debug, plugin.label);
  const artifactBase = args.output ? final.replace(/\.(deobf\.luau|luau)$/, '')
    : path.join(outdir, path.basename(job.base));
  try {
    job.source = detectModule.restoreHeaderNewline(source);
    if (job.source !== source) {
      process.stderr.write('[*] header comment ran into the code: split it\n');
      job.sourcePath = job.write(job.path('.src.lua'), job.source, 'latin1');
    }

    const started = Date.now();
    const result = plugin.name === 'generic' ? await driver.runGeneric(job) : await driver.run(job);
    const elapsed = ((Date.now() - started) / 1000).toFixed(1);
    fs.mkdirSync(path.dirname(path.resolve(final)), { recursive: true });
    const bytes = fs.statSync(result).size;
    const cap = Math.floor(args.maxOutput * MB);
    if (cap > 0 && bytes > cap) {
      // A VM lift writes one line per executed instruction, so a large script
      // can produce a file too big to move. Keep the head and say what was cut.
      const text = fs.readFileSync(result, 'latin1');
      let cut = text.lastIndexOf('\n', cap);
      if (cut < 0) cut = cap;
      fs.writeFileSync(final,
        text.slice(0, cut) +
        `\n-- output truncated: ${bytes} bytes in total, this file keeps the first ${cut}\n` +
        '-- raise --max-output to keep more\n', 'latin1');
      process.stderr.write(`[!] output capped at ${args.maxOutput} MB (full lift was ${(bytes / MB).toFixed(1)} MB)\n`);
    } else {
      fs.copyFileSync(result, final);
    }
    process.stderr.write(`[+] result: ${final} (${fs.statSync(final).size} bytes, ${elapsed}s)\n`);
    if (fs.statSync(final).size >= SHARE_LIMIT) {
      // gzip so a big result still fits a chat or web upload limit
      const gz = final + '.gz';
      fs.writeFileSync(gz, zlib.gzipSync(fs.readFileSync(final)));
      process.stderr.write(`[+] gzipped: ${gz}\n`);
    }
    return final;
  } finally {
    try {
      const baseName = path.basename(job.base);
      for (const name of fs.readdirSync(workdir)) {
        if (!name.startsWith(baseName + '.')) continue;
        const suffix = name.slice(baseName.length);
        const keep = args.debug || suffix === '.vm.luau'
          || (suffix === '.strings.txt' && (args.strings || process.env.DEOB_FULL_CAPTURE === '1'))
          || (suffix === '.deobf.luau.harness.luau' && args.keepHarness)
          || (suffix.startsWith('.cfg') && process.env.DEOB_KEEP_CFG);
        const dest = artifactBase + suffix;
        if (keep && !sameFile(dest, final) && !sameFile(dest, absInput)) {
          fs.mkdirSync(path.dirname(path.resolve(dest)), { recursive: true });
          fs.copyFileSync(path.join(workdir, name), dest);
          process.stderr.write(`[+] artifact: ${dest}\n`);
        }
      }
    } finally {
      fs.rmSync(workdir, { recursive: true, force: true });
    }
  }
}

function sameFile(a, b) {
  const left = path.resolve(a);
  const right = path.resolve(b);
  if (left === right || (process.platform === 'win32' && left.toLowerCase() === right.toLowerCase())) return true;
  if (!fs.existsSync(left) || !fs.existsSync(right)) return false;
  const x = fs.statSync(left, { bigint: true });
  const y = fs.statSync(right, { bigint: true });
  return x.ino !== 0n && x.dev === y.dev && x.ino === y.ino;
}

async function main() {
  let args;
  try {
    args = parseArgs(process.argv.slice(2));
  } catch (err) {
    console.error('[!] ' + err.message);
    process.exitCode = 2;
    return;
  }

  if (args.version) {
    console.log(`${PKG.name} ${PKG.version}`);
    return;
  }

  if (args.help || args.inputs.length === 0) {
    const usage = 'Usage: deob <file.lua | folder> [...] [-o <output.lua>] [--detect [--json] | --no-devirt] [--best] [--debug] [--max-output <MB>] [--version]';
    if (args.help) console.log(usage);
    else { console.error(usage); process.exitCode = 2; }
    return;
  }

  const files = collectInputFiles(args.inputs);
  if (files.length === 0) {
    console.error('[!] no valid .lua / .luau input files found');
    process.exit(1);
  }

  if (args.detect) {
    const rows = [];
    for (const file of files) {
      const source = fs.readFileSync(file, 'latin1');
      let plugin, confidence, version;
      if (args.plugin) { plugin = detectModule.byName(args.plugin); confidence = 1.0; }
      else ({ plugin, confidence, version } = detectModule.detect(source));
      const text = version ? version.text : null;
      rows.push({
        file: path.basename(file),
        obfuscator: plugin.name,
        confidence: Number(confidence.toFixed(2)),
        label: text ? version.label : plugin.label,
        version: text,
      });
      if (!args.json) {
        // Five tab-separated fields (the fifth, the exact version, was added in
        // 1.1.0; the first four keep the documented order).
        console.log([rows[rows.length - 1].file, plugin.name, confidence.toFixed(2),
          rows[rows.length - 1].label, text === null ? '-' : text].join('\t'));
      }
    }
    if (args.json) console.log(JSON.stringify(rows.length === 1 ? rows[0] : rows));
    return;
  }

  if (files.length > 1 && args.output) {
    process.stderr.write('[!] --output is ignored for multiple inputs (each file goes into its own output/ folder)\n');
    args.output = null;
  }

  let succeeded = 0;
  let failed = 0;

  const results = [];
  for (const file of files) {
    process.stderr.write(`\n[*] processing ${file}\n`);
    try {
      const res = await processFile(file, args);
      if (res) { succeeded++; results.push({ file: path.basename(file), ok: true, output: res }); }
      else { failed++; results.push({ file: path.basename(file), ok: false }); }
    } catch (err) {
      process.stderr.write(`[!] failed on ${path.basename(file)}: ${err.message || err}\n`);
      failed++;
      results.push({ file: path.basename(file), ok: false, error: err.message || String(err) });
    }
  }

  if (args.json) console.log(JSON.stringify(results.length === 1 ? results[0] : results));

  process.stderr.write(`\n[*] done: ${succeeded} succeeded, ${failed} failed out of ${files.length}\n`);
  if (failed > 0 && succeeded === 0) process.exit(1);
}

main().catch(err => {
  process.stderr.write('[!] Fatal error: ' + (err.message || err) + '\n');
  process.exit(1);
});
