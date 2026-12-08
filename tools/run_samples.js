'use strict';

// Byte-exact regression over the public Luraph v15.1 fixtures in
// samples/v15.1/. Each input is identified, lifted, and compared with the
// recorded output in samples/v15.1/expected/. Function counts are asserted
// against the independently recorded baseline in docs/USAGE.md (Performance),
// so a lift that silently degrades to fewer recovered functions fails here
// even if the text still matches.
//
//   node tools/run_samples.js           # all fixtures
//   node tools/run_samples.js --keep    # keep output/ for inspection
//
// Requires the Luau tools (python tools/build_luau.py) and Python 3.10+.

const fs = require('fs');
const path = require('path');
const os = require('os');
const { spawnSync } = require('child_process');

const ROOT = path.join(__dirname, '..');
const SAMPLES = path.join(ROOT, 'samples', 'v15.1');
const CLI = path.join(ROOT, 'src', 'node', 'cli.js');
const KEEP = process.argv.includes('--keep');

// Documented baseline: sample hash -> recovered functions.
const EXPECTED_FUNCTIONS = {
  '2153b779fa7a87f2': 3,
  '390ea6acb88b8f9f': 1,
  'cf96f658de290478': 2,
  'e20f3887d419069f': 3,
  'stage_late_1_plain': 35,
};

function run(args) {
  return spawnSync(process.execPath, [CLI, ...args], {
    encoding: 'utf8',
    timeout: 600000,
    maxBuffer: 64 * 1024 * 1024,
  });
}

function main() {
  if (!fs.existsSync(SAMPLES)) {
    console.error('[!] ' + SAMPLES + ' is missing');
    process.exit(1);
  }
  const inputs = fs.readdirSync(SAMPLES)
    .filter(name => name.endsWith('.lua'))
    .sort();
  if (!inputs.length) {
    console.error('[!] no .lua fixtures in ' + SAMPLES);
    process.exit(1);
  }

  const work = fs.mkdtempSync(path.join(os.tmpdir(), 'deob_samples_'));
  let failures = 0;

  for (const name of inputs) {
    const stem = name.replace(/\.lua$/, '');
    const input = path.join(SAMPLES, name);
    const expectedPath = path.join(SAMPLES, 'expected', stem + '.luau');
    const output = path.join(work, stem + '.luau');

    const detect = run([input, '--detect', '--json']);
    let id = null;
    try { id = JSON.parse(detect.stdout); } catch { /* reported below */ }
    if (!id || id.obfuscator !== 'luraph_v15' || id.version !== '15.1') {
      failures++;
      console.error(`FAIL ${stem}: identification ${detect.stdout.trim() || detect.stderr.trim()}`);
      continue;
    }

    const started = Date.now();
    const res = run([input, '-o', output, '--timeout', '120', '--budget', '30']);
    const elapsed = ((Date.now() - started) / 1000).toFixed(1);
    if (res.status !== 0 || !fs.existsSync(output)) {
      failures++;
      console.error(`FAIL ${stem}: exit ${res.status}\n${res.stderr.slice(-1200)}`);
      continue;
    }

    const got = fs.readFileSync(output);
    const status = got.toString('utf8').startsWith('-- Devirtualization unavailable.')
      ? 'trace' : 'lift';
    if (status !== 'lift') {
      failures++;
      console.error(`FAIL ${stem}: fell back to a behaviour trace (${elapsed}s)\n${res.stderr.slice(-1200)}`);
      continue;
    }

    const stats = /(\d+)\s+functions,/.exec(res.stderr);
    const functions = stats ? Number(stats[1]) : null;
    const want = EXPECTED_FUNCTIONS[stem];

    let same = false;
    if (fs.existsSync(expectedPath)) {
      same = Buffer.compare(got, fs.readFileSync(expectedPath)) === 0;
    } else {
      // No recorded golden yet: write it, but do not report the sample as passing.
      fs.mkdirSync(path.dirname(expectedPath), { recursive: true });
      fs.writeFileSync(expectedPath, got);
      console.error(`NEW  ${stem}: recorded golden at ${path.relative(ROOT, expectedPath)}`);
    }

    const countOk = want === undefined || functions === want;
    if (same && countOk) {
      console.log(`ok   ${stem}: ${got.length} bytes, ${functions} functions, ${elapsed}s`);
    } else {
      failures++;
      console.error(`FAIL ${stem}: ${same ? '' : 'output differs from golden; '}` +
        `${countOk ? '' : `expected ${want} functions, got ${functions}; `}${got.length} bytes, ${elapsed}s`);
    }
  }

  if (KEEP) console.log('outputs kept in ' + work);
  else fs.rmSync(work, { recursive: true, force: true });

  if (failures) {
    console.error(`\n${failures} of ${inputs.length} sample(s) failed`);
    process.exit(1);
  }
  console.log(`\nall ${inputs.length} sample(s) passed`);
}

main();
