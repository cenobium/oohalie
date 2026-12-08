'use strict';

// A Luraph v15 "VM chunk" is one Lua table of closures, called at the end:
//
//   return setmetatable({ ...entries... }, {}):Ys(...)
//
// Some builds inline their bootstrap and run fine. Others are only the VM
// object: their entry takes the bytecode buffer as argument 1, and nothing in
// the file supplies it. Those cannot trace (0 statements recorded), but every
// entry in the table is plain Luau, so it is printed here as a script instead
// of an empty trace.
//
// Most entries are makers: `function(a,b,c) return function(j) ... end end`.
// The outer level only buffers the VM's upvalue table, so it is removed and
// each entry becomes a named function of its upvalue table `j`.
//
// The entry ranges come from the Luau AST, not from scanning text: a hand
// scanner split function bodies at their commas.

const vmmap = require('./vmmap');
const { format } = require('./luaformat');

const RESERVED = new Set([
  'and', 'break', 'continue', 'do', 'else', 'elseif', 'end', 'false', 'for',
  'function', 'if', 'in', 'local', 'nil', 'not', 'or', 'repeat', 'return',
  'then', 'true', 'until', 'while',
]);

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

// `function(...) return function(j) ... end end` -> the inner function.
function unwrapMaker(node) {
  if (!node || node.type !== 'AstExprFunction') return null;
  const body = node.body && node.body.body;
  if (!body || body.length !== 1) return null;
  const stmt = body[0];
  if (!stmt || stmt.type !== 'AstStatReturn' || !stmt.list || stmt.list.length !== 1) return null;
  const inner = stmt.list[0];
  if (!inner || inner.type !== 'AstExprFunction') return null;
  return inner;
}

function makeName(base, used) {
  let name = String(base).replace(/[^A-Za-z0-9_]/g, '_').replace(/^(\d)/, '_$1');
  if (!name) name = 'entry';
  if (RESERVED.has(name)) name += '_';
  let unique = name;
  for (let i = 2; used.has(unique); i++) unique = name + '_' + i;
  used.add(unique);
  return unique;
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

  const items = [];
  for (const item of tail.table.items || []) {
    const k = keyOf(lines, item);
    if (!k || !item.value) continue;
    items.push({ ...k, node: item.value, text: vmmap.textOf(lines, item.value).trim() });
  }
  if (items.length < 16) return null;

  const used = new Set();
  for (const it of items) {
    it.inner = unwrapMaker(it.node);
    it.name = makeName(it.num ? 'fn_' + it.key : it.key, used);
  }
  // Makers are the script's own functions; the rest are VM handlers, opcode
  // tables and dispatchers. Print the script first so a reader meets it first.
  const script = items.filter((it) => it.inner);
  const runtime = items.filter((it) => !it.inner);

  const out = [];
  out.push('-- Extracted from a Luraph v15 VM chunk by deob.');
  out.push(`-- The file ends with \`:${tail.entry}(${tail.args})\`. That entry takes the bytecode`);
  out.push('-- buffer as argument 1, and the file contains no bytecode, so the chunk cannot run.');
  out.push(`-- The table holds ${script.length} script functions and ${runtime.length} VM helpers.`);
  out.push('-- Each entry is the plain Luau the chunk stores. Makers');
  out.push('-- (`function(...) return function(up) ... end end`) are flattened to one named');
  out.push('-- function per entry; `j` is the entry\'s upvalue/state table.');
  out.push('');

  out.push(`-- ===== Script functions (${script.length}) =====`);
  out.push('');
  for (const group of [script, runtime]) {
    if (group === runtime) {
      out.push(`-- ===== VM runtime: dispatchers, opcode handlers, tables (${runtime.length}) =====`);
      out.push('');
    }
    for (const it of group) {
      const value = it.inner ? vmmap.textOf(lines, it.inner).trim() : it.text;
      out.push(it.num ? `-- [${it.key}]` : `-- ${it.key}`);
      if (/^function\b/.test(value)) {
        const body = format(`local function ${it.name}${value.replace(/^function/, '').replace(/\s*$/, '')}`);
        out.push(body.replace(/\n+$/, ''));
      } else {
        out.push(`local ${it.name} = ${value}`);
      }
      out.push('');
    }
  }

  out.push('local H = {}');
  for (const it of items) out.push(`H${it.num ? `[${it.key}]` : `.${it.key}`} = ${it.name}`);
  out.push('');
  out.push('return H');

  return {
    text: out.join('\n') + '\n',
    entries: items.length,
    makers: script.length,
    entry: tail.entry,
    reason: `entry \`${tail.entry}(${tail.args})\` needs the bytecode buffer as argument 1; the file has none`,
  };
}

module.exports = { extract };
