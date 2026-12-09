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

// The maker's own parameter is the VM state table. Rename that declaration (and
// only that one: the obfuscator also uses `j` for loops and nested parameters)
// to `state`, so the naming pass leaves it alone and a reader sees what it is.
function nameState(source, starts, lines, inner) {
  // The state table is the parameter the first `local x = p[n]` reads, which is
  // not always the first one, and its name is not always `j`: most entries use
  // `function(E) local x = E[1]`, some `function(j, E) local x = E[1]`, and a
  // few repeat the name with a second parameter that shadows the first.
  const params = inner.args || [];
  let decl = null;
  const first = (inner.body.body || [])[0];
  if (first && first.type === 'AstStatLocal') {
    const val = (first.values || [])[0];
    if (val && val.type === 'AstExprIndexExpr' && val.expr && val.expr.type === 'AstExprLocal') {
      const local = val.expr.local;
      if (params.some((p) => p.location === local.location)) decl = local;
    }
  }
  // No prologue read: keep the old behaviour and only touch a `j` first arg.
  if (!decl) {
    const head = params[0];
    if (!head || head.name !== 'j') return vmmap.textOf(lines, inner).trim();
    decl = head;
  }
  const spans = [decl.location];
  vmmap.walkAst(inner, (n) => {
    if (n.type === 'AstExprLocal' && n.local && n.local.location === decl.location) {
      spans.push(n.location);
    }
  });
  const [head] = inner.location.split(' - ');
  const [l0, c0] = head.split(',').map(Number);
  const base = starts[l0] + c0;
  let out = vmmap.textOf(lines, inner);
  const abs = [...new Set(spans)].map((loc) => {
    const [a, b] = loc.split(' - ');
    const [l1, c1] = a.split(',').map(Number);
    const [l2, c2] = b.split(',').map(Number);
    return [starts[l1] + c1 - base, starts[l2] + c2 - base];
  }).sort((x, y) => y[0] - x[0]);
  for (const [s, e] of abs) {
    if (out.slice(s, e) !== decl.name) continue;   // offset drift guard
    out = out.slice(0, s) + 'state' + out.slice(e);
  }
  return out.trim();
}

function makeName(base, used) {
  let name = String(base).replace(/[^A-Za-z0-9_]/g, '_').replace(/^(\d)/, '_$1');
  if (!name) name = 'entry';
  if (RESERVED.has(name)) name += '_';
  let unique = name;
  for (let i = 2; used.has(unique); i++) unique = name + i;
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

  for (const it of items) it.inner = unwrapMaker(it.node);
  // Makers are the script's own functions; the rest are VM handlers, opcode
  // tables and dispatchers. Print the script first so a reader meets it first.
  const script = items.filter((it) => it.inner);
  const runtime = items.filter((it) => !it.inner);

  // Script functions get plain sequential names, like the lifted output of a
  // normal file. The entry key stays in a comment for traceability.
  const scriptUsed = new Set();
  for (const it of script) it.name = makeName('fn', scriptUsed);
  const runtimeUsed = new Set();
  for (const it of runtime) it.name = makeName(it.num ? 'vm_' + it.key : it.key, runtimeUsed);

  const out = [];
  out.push('-- The script a Luraph v15 VM chunk carries, extracted by deob.');
  out.push(`-- The chunk ends with \`:${tail.entry}(${tail.args})\`, and that entry needs the bytecode`);
  out.push('-- buffer as argument 1. The buffer is not in this file, so the chunk cannot run.');
  out.push(`-- What is left is plain Luau: ${script.length} script function${script.length === 1 ? '' : 's'}.`);
  out.push('-- Each was a maker, `function(...) return function(j) ... end end`; the unused');
  out.push('-- outer level is removed here. `state` is the VM state table; `state[1..n]`');
  out.push('-- are the function\'s upvalues. `-- [key]` is the entry key in the original table.');
  out.push('');

  const starts = [];
  for (let i = 0, at = 0; i < lines.length; i++) { starts.push(at); at += lines[i].length + 1; }

  for (const it of script) {
    const value = nameState(source, starts, lines, it.inner);
    out.push(`-- [${it.key}]`);
    if (/^function\b/.test(value)) {
      const body = format(`local function ${it.name}${value.replace(/^function/, '').replace(/\s*$/, '')}`);
      out.push(body.replace(/\n+$/, ''));
    } else {
      out.push(`local ${it.name} = ${value}`);
    }
    out.push('');
  }

  const vm = [];
  vm.push(`-- The VM runtime of a Luraph v15 chunk: ${runtime.length} dispatchers, opcode`);
  vm.push('-- handlers and tables. The script calls these through its state table `j`; they');
  vm.push('-- are not part of the script source.');
  vm.push('');
  for (const it of runtime) {
    const value = it.text;
    vm.push(it.num ? `-- [${it.key}]` : `-- ${it.key}`);
    if (/^function\b/.test(value)) {
      const body = format(`local function ${it.name}${value.replace(/^function/, '').replace(/\s*$/, '')}`);
      vm.push(body.replace(/\n+$/, ''));
    } else {
      vm.push(`local ${it.name} = ${value}`);
    }
    vm.push('');
  }

  return {
    text: out.join('\n') + '\n',
    vmText: vm.join('\n') + '\n',
    entries: items.length,
    makers: script.length,
    entry: tail.entry,
    reason: `entry \`${tail.entry}(${tail.args})\` needs the bytecode buffer as argument 1; the file has none`,
  };
}

module.exports = { extract };
