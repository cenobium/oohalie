'use strict';

const assert = require('node:assert/strict');
const test = require('node:test');
const { chunkKey, takeChunks, mark } = require('../node/harness');
const { platformKey } = require('../node/platform');
const { detect, headerVersion } = require('../node/detect');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const vmchunk = require('../node/vmchunk');

test('platform keys cover Windows, Linux, and both macOS architectures', () => {
  assert.equal(platformKey('win32', 'x64'), 'windows-x86_64');
  assert.equal(platformKey('linux', 'x64'), 'linux-x86_64');
  assert.equal(platformKey('darwin', 'x64'), 'macos-x86_64');
  assert.equal(platformKey('darwin', 'arm64'), 'macos-aarch64');
});

test('chunkKey matches the protocol hash for short and large inputs', () => {
  for (const source of ['hello', 'a'.repeat(1_000_000), '\0\xffsample']) {
    const bytes = Buffer.from(source, 'latin1');
    let hash = 0;
    for (const byte of bytes) hash = (hash * 31 + byte) % 0x80000000;
    assert.equal(chunkKey(source), `${bytes.length}_${hash}`);
  }
});

test('headerVersion reads major and minor from the Luraph banner', () => {
  assert.equal(headerVersion('-- This file was protected using Luraph Obfuscator v15.1 [https://lura.ph/]\n').text, '15.1');
  assert.equal(headerVersion('-- This file was protected using Luraph Obfuscator v14.9 [lura.ph/]').text, '14.9');
  assert.equal(headerVersion('-- This file was protected using Luraph Obfuscator v15 [https://lura.ph/]').text, '15');
  assert.equal(headerVersion('-- This file was protected using Luraph Obfuscator v15.1 [https://lura.ph/]').label, 'Luraph v15.1');
  assert.equal(headerVersion('print("nothing to see")'), null);
});

test('detect reports the exact version and keeps the driver label stable', () => {
  const v151 = '-- This file was protected using Luraph Obfuscator v15.1 [https://lura.ph/]\nreturn setmetatable({[1]=bit32.bxor},{})\n';
  const v15 = detect(v151);
  assert.equal(v15.plugin.name, 'luraph_v15');
  assert.equal(v15.plugin.label, 'Luraph v15');        // driver compares on this
  assert.equal(v15.version.text, '15.1');              // user-facing exact version
  assert.equal(v15.version.label, 'Luraph v15.1');
  assert.equal(v15.confidence, 1.0);

  const v149 = detect('-- This file was protected using Luraph Obfuscator v14.9 [https://lura.ph/]\nlocal x = 1\n');
  assert.equal(v149.plugin.name, 'luraph_v14');
  assert.equal(v149.plugin.label, 'Luraph v14.x');     // driver compares on this
  assert.equal(v149.version.text, '14.9');

  const plain = detect('print("hello")\n');
  assert.equal(plain.plugin.name, 'generic');
  assert.equal(plain.version, null);
});

test('vmchunk extracts a VM chunk table and names its entry', () => {
  const entries = Array.from({ length: 20 }, (_, i) => `[${i}]=function(a)return a+${i} end`);
  const src = 'return setmetatable({' + entries.join(',')
    + ',[99]=function(a,b)return function(j)local x=j[1];return x end end'
    + ',Xs=function(j,...)local s=j[1](...);return s end},{}):Ys(...);\n';
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'vmchunk_'));
  const file = path.join(dir, 'chunk.lua');
  fs.writeFileSync(file, src, 'latin1');
  try {
    const out = vmchunk.extract(src, file);
    assert.ok(out, 'shape should be recognised');
    assert.equal(out.entries, 22);
    assert.equal(out.makers, 1);
    assert.equal(out.entry, 'Ys');
    assert.match(out.reason, /bytecode buffer as argument 1/);
    // the script part: one named function per maker, no table, no VM helpers.
    // `env` is the state table and `slot1` its unnamed first upvalue.
    assert.match(out.text, /^-- \[99\]\nlocal function fn\(env\)\n\tlocal slot1 = env\[1\];\n\treturn slot1\nend$/m);
    assert.doesNotMatch(out.text, /state\[|\bup\d/);
    assert.doesNotMatch(out.text, /local H = \{\}/);
    assert.doesNotMatch(out.text, /Xs/);
    assert.doesNotMatch(out.text, /return a \+ 0/);
    // VM helpers go to their own text, not into the script
    assert.match(out.vmText, /^-- \[0\]\nlocal function vm_0\(a\)$/m);
    assert.match(out.vmText, /^-- \[3\]\nlocal function vm_3\(a\)$/m);
    assert.match(out.vmText, /^-- Xs\nlocal function Xs\(j, \.\.\.\)$/m);
    const plain = path.join(dir, 'plain.lua');
    fs.writeFileSync(plain, 'local a = 1\n', 'latin1');
    assert.equal(vmchunk.extract('local a = 1\n', plain), null);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

test('takeChunks reassembles segmented chunk data and reports gaps', () => {
  const header = `${mark('CHUNK ')}k 4 2`;
  const part1 = `${mark('CHUNKDATA ')}k 1 6162`;
  const part2 = `${mark('CHUNKDATA ')}k 2 6364`;
  const good = [header, part1, part2, 'kept line'].join('\n');
  const parsed = takeChunks(good);
  assert.deepEqual(parsed.chunks, [['k', 'abcd']]);
  assert.deepEqual(parsed.incomplete, []);
  assert.equal(parsed.body, 'kept line');

  const truncated = takeChunks([header, part1].join('\n'));
  assert.deepEqual(truncated.chunks, []);
  assert.equal(truncated.incomplete.length, 1);
  assert.match(truncated.incomplete[0].reason, /missing chunk data record\(s\): 2/);

  const short = takeChunks([`${mark('CHUNK ')}k 8 1`, `${mark('CHUNKDATA ')}k 1 6162`].join('\n'));
  assert.deepEqual(short.chunks, []);
  assert.match(short.incomplete[0].reason, /captured 2 bytes, expected 8/);
});

test('takeChunks leaves bodies without chunk markers untouched', () => {
  const body = 'print(1)\nprint(2)';
  const parsed = takeChunks(body);
  assert.equal(parsed.body, body);
  assert.deepEqual(parsed.chunks, []);
});
