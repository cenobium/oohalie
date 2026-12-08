'use strict';

// A Luraph v15 "VM chunk" is one Lua table of closures, called at the end:
//
//   return setmetatable({ ...entries... }, {}):Ys(...)
//
// Some builds inline their bootstrap and run fine. Others are only the VM
// object: their entry takes the bytecode buffer as argument 1, and nothing in
// the file supplies it. Those cannot trace (0 statements recorded), but every
// entry in the table is plain Luau, so it is printed here as an indexable
// table instead of an empty trace.
//
// The entry ranges come from the Luau AST, not from scanning text: a hand
// scanner split function bodies at their commas.

const vmmap = require('./vmmap');

function keyOf(lines, item) {
  const key = item.key;
  if (!key) return null;
  if (key.type === 'AstExprConstantNumber') return { num: true, key: String(key.value) };
  if (key.type === 'AstExprConstantString') return { num: false, key: key.value };
  const text = vmmap.textOf(lines, key).replace(/^\[|\]$/g, '').trim();
  return /^\d+$/.test(text) ? { num: true, key: text } : { num: false, key: text };
}

/**
 * The `return setmetatable(<table>, <meta>):<entry>(<args>)` tail, if present.
 */
function chunkTail(root, lines) {
  let found = null;
  vmmap.walkAst(root, (node) => {
    if (found || node.type !== 'AstStatReturn' || !node.list || node.list.length !== 1) return;
    const call = node.list[0];
    if (call.type !== 'AstExprCall' || !call.func || call.func.type !== 'AstExprIndexName') return;
    const inner = call.func.expr;
    if (!inner || inner.type !== 'AstExprCall' || !inner.args || !inner.args.length) return;
    if (!(inner.func.type === 'AstExprGlobal' && inner.func.global === 'setmetatable')) return;
    const table = inner.args[0];
    if (!table || table.type !== 'AstExprTable') return;
    found = {
      table,
      entry: call.func.index || 'the entry function',
      args: (call.args || []).map((a) => vmmap.textOf(lines, a)).join(', '),
    };
  });
  return found;
}

/**
 * If `source` is a Luraph VM chunk, return its table as Luau text.
 * @param {string} source file text, latin1
 * @param {string} filePath path the AST is read from
 * @returns {{text:string, entries:number, entry:string, reason:string}|null}
 */
function extract(source, filePath) {
  let root;
  try {
    root = vmmap.loadAst(filePath);
  } catch (e) {
    return null;
  }
  const lines = source.split('\n');
  const tail = chunkTail(root, lines);
  if (!tail) return null;
  const entries = [];
  for (const item of tail.table.items || []) {
    const k = keyOf(lines, item);
    if (!k || !item.value) continue;
    entries.push({ ...k, text: vmmap.textOf(lines, item.value).trim() });
  }
  if (entries.length < 16) return null;
  const out = [];
  out.push('-- Extracted from a Luraph v15 VM chunk by deob.');
  out.push(`-- The file ends with \`:${tail.entry}(${tail.args})\`. That entry takes the bytecode`);
  out.push('-- buffer as argument 1, and the file contains no bytecode, so the chunk cannot run.');
  out.push('-- Each table entry below is plain Luau, printed one per line in source order.');
  out.push('local H = {}');
  for (const e of entries) {
    out.push(`H${e.num ? `[${e.key}]` : `.${e.key}`} = ${e.text}`);
  }
  out.push('');
  out.push('return H');
  return {
    text: out.join('\n') + '\n',
    entries: entries.length,
    entry: tail.entry,
    reason: `entry \`${tail.entry}(${tail.args})\` needs the bytecode buffer as argument 1; the file has none`,
  };
}

module.exports = { extract };
