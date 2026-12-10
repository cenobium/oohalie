'use strict';

// Naming for the closures of a Luraph v15 VM chunk.
//
// Every table entry is a maker: `function(...) return function(j) ... end end`.
// The inner function reads its upvalues from the VM state table as `j[1]`,
// `j[2]`, ... at the top, so a reader meets `up1`, `up2`, `state[5]` instead of
// the library, service or config lookup the slot actually holds.
//
// This module rewrites one maker before formatting:
//   * the state table parameter becomes `env`;
//   * each `env[k]` slot is named from how the code uses it (`math`, `vector2`,
//     `task`, `httpService`, `getSetting`, `instance`, `ctx`, ...);
//   * `state[k]` reads outside the prologue become those names too;
//   * parameters used as a controller object become `ctx`, as an Instance
//     `instance`, as a player `player`.
//
// It also names a whole function from its own content, so 900 entries are not
// all called `fn`.
//
// Every edit is a span replacement taken from the Luau AST, applied right to
// left, so tokens the obfuscator wrote survive unchanged.

const vmmap = require('./vmmap');

const LIB_BY_PROP = {
  // Vector3 / Vector2
  zero: 'vector3', one: 'vector3', xAxis: 'vector3', yAxis: 'vector3', zAxis: 'vector3',
  // math
  max: 'math', min: 'math', clamp: 'math', floor: 'math', ceil: 'math', abs: 'math',
  huge: 'math', pi: 'math', round: 'math', sqrt: 'math', pow: 'math', sign: 'math',
  fmod: 'math', exp: 'math', log: 'math', noise: 'math', random: 'math',
  // table
  sort: 'table', insert: 'table', remove: 'table', concat: 'table', unpack: 'table',
  create: 'table', clear: 'table', clone: 'table', freeze: 'table',
  // string
  format: 'string', gsub: 'string', sub: 'string', rep: 'string', lower: 'string',
  upper: 'string', split: 'string', gmatch: 'string', byte: 'string', char: 'string',
  // os / task / file
  clock: 'os', date: 'os', difftime: 'os',
  wait: 'task', spawn: 'task', delay: 'task', defer: 'task', cancel: 'task',
  isfile: 'file', readfile: 'file', writefile: 'file', listfiles: 'file',
  makefolder: 'file', isfolder: 'file', delfile: 'file',
  // services
  JSONEncode: 'httpService', JSONDecode: 'httpService', GenerateGUID: 'httpService',
  HttpGet: 'http', HttpGetAsync: 'http', HttpPost: 'http', HttpPostAsync: 'http',
  GetMouse: 'userInputService', GetFocusedTextBox: 'userInputService',
};

// `t:Method()` calls that only an Instance answers.
const INSTANCE_METHODS = new Set([
  'FindFirstChild', 'FindFirstChildOfClass', 'FindFirstChildWhichIsA', 'WaitForChild',
  'GetChildren', 'GetDescendants', 'GetAttribute', 'SetAttribute', 'GetAttributes',
  'IsA', 'IsDescendantOf', 'GetPropertyChangedSignal', 'GetPivot', 'SetPrimaryPartCFrame',
  'GetConnectedParts', 'GetJoints', 'GetMass', 'BreakJoints', 'Clone', 'Destroy',
  'PivotTo', 'GetBoundingBox', 'GetExtentsSize',
]);

const CONTROLLER_METHODS = new Set([
  'status', 'valid', 'fail', 'warn', 'log', 'debug', 'diagnostic', 'diagnosticFailure',
  'diagnosticTarget', 'notify', 'expect', 'describe', 'step', 'run', 'tick',
]);

const GENERIC_PROP = new Set([
  'new', 'Name', 'Value', 'Parent', 'Position', 'Size', 'Color', 'Text', 'Enabled',
  'Visible', 'Transparency', 'CFrame', 'Character', 'Humanoid', 'Magnitude', 'Unit',
  'PrimaryPart', 'AssemblyLinearVelocity', 'AssemblyAngularVelocity', 'Health',
]);

const STOP_NAME = new Set([
  'function', 'local', 'return', 'then', 'else', 'elseif', 'table', 'string', 'math',
  'task', 'os', 'game', 'workspace', 'script', 'Enum', 'Instance', 'Drawing', 'pcall',
  'type', 'typeof', 'tostring', 'tonumber', 'ipairs', 'pairs', 'next', 'print', 'warn',
  'error', 'assert', 'select', 'setmetatable', 'getmetatable', 'rawget', 'rawset',
  'unpack', 'tick', 'time', 'wait', 'spawn', 'delay', 'find', 'match', 'format',
  'insert', 'remove', 'concat', 'sort', 'status', 'valid', 'expect', 'describe',
  'thenable', 'update', 'draw', 'render', 'setup', 'init', 'start', 'stop',
  'the', 'and', 'for', 'with', 'from', 'into', 'this', 'that', 'has', 'not', 'are',
]);

const RESERVED = new Set([
  'and', 'break', 'continue', 'do', 'else', 'elseif', 'end', 'false', 'for', 'function',
  'if', 'in', 'local', 'nil', 'not', 'or', 'repeat', 'return', 'then', 'true', 'until',
  'while',
]);

function camel(input) {
  if (!input) return null;
  const parts = String(input).replace(/[^A-Za-z0-9]+/g, ' ').trim().split(/\s+/).filter(Boolean);
  if (!parts.length) return null;
  let w = parts.map((p, i) => (i === 0 ? p[0].toLowerCase() + p.slice(1) : p[0].toUpperCase() + p.slice(1)))
    .join('').replace(/[^A-Za-z0-9_]/g, '');
  if (!w || /^\d/.test(w) || RESERVED.has(w)) return null;
  return w.length > 40 ? w.slice(0, 40) : w;
}

/** Walk with the parent node, so a local read can be classified by context. */
function walk(node, parent, fn) {
  if (!node || typeof node !== 'object') return;
  if (Array.isArray(node)) {
    for (const item of node) walk(item, parent, fn);
    return;
  }
  if (!node.type) return;
  fn(node, parent);
  for (const key of Object.keys(node)) {
    if (key === 'location' || key === 'type') continue;
    const value = node[key];
    if (value && typeof value === 'object') walk(value, node, fn);
  }
}

function feature() {
  return { props: [], methods: [], calls: 0, args: [], assigns: 0, strings: [] };
}

function addFeatures(feat, node, parent) {
  if (!parent) return;
  if (parent.type === 'AstExprIndexName' && parent.expr === node) {
    (parent.op === ':' ? feat.methods : feat.props).push(parent.index);
    return;
  }
  if (parent.type === 'AstExprIndexExpr' && parent.expr === node) {
    const key = parent.index;
    if (key && key.type === 'AstExprConstantString') feat.props.push(key.value);
    return;
  }
  if (parent.type === 'AstExprCall' && parent.func === node) {
    feat.calls++;
    for (const arg of parent.args || []) {
      if (arg.type === 'AstExprConstantString') feat.strings.push(arg.value);
      feat.args.push(arg.type);
    }
    return;
  }
  if ((parent.type === 'AstStatAssign' || parent.type === 'AstStatCompoundAssign')
    && (parent.vars || []).includes(node)) {
    feat.assigns++;
  }
}

function chooseSlotName(feat) {
  const votes = new Map();
  const vote = (name, weight) => votes.set(name, (votes.get(name) || 0) + weight);
  for (const prop of feat.props) {
    const lib = LIB_BY_PROP[prop];
    if (lib) vote(lib, 2);
  }
  if (feat.props.includes('new')) {
    const vector = feat.args.filter((t) => t === 'AstExprConstantNumber').length;
    if (vector === 3) vote('vector3', 3);
    else if (vector === 2) vote('vector2', 3);
    else if (vector === 1) vote('vector2', 1);
    else vote('vector3', 1);
  }
  if (feat.methods.includes('SetText') || feat.props.includes('Text')) vote('textLabel', 2);
  if (feat.props.includes('Character') || feat.props.includes('Humanoid')) vote('player', 3);
  if (feat.methods.includes('JSONEncode') || feat.methods.includes('JSONDecode')) vote('httpService', 4);
  if (feat.methods.some((m) => INSTANCE_METHODS.has(m))) vote('instance', 3);
  if (feat.methods.some((m) => CONTROLLER_METHODS.has(m))) vote('ctx', 2);
  if (feat.methods.length && feat.methods.every((m) => INSTANCE_METHODS.has(m))) vote('instance', 2);

  if (votes.size) {
    const best = [...votes.entries()].sort((a, b) => b[1] - a[1] || a[0].localeCompare(b[0]))[0];
    return best[0];
  }
  if (feat.calls && feat.strings.length) return 'getSetting';
  if (feat.calls && feat.args.length === 1) {
    if (feat.args[0] === 'AstExprConstantString') return 'lookup';
    if (feat.args[0] === 'AstExprConstantNumber') return 'index';
    return 'convert';
  }
  if (feat.calls) return 'callback';
  if (feat.props.length) {
    const prop = feat.props.find((p) => !GENERIC_PROP.has(p)) || feat.props[0];
    return camel('the ' + prop) || 'instance';
  }
  return null;
}

function uniqueName(base, used) {
  if (!base) return null;
  let name = base;
  for (let i = 2; used.has(name); i++) name = base + i;
  return name;
}

function isStateParam(inner) {
  const params = inner.args || [];
  const first = (inner.body.body || [])[0];
  if (first && first.type === 'AstStatLocal') {
    const value = (first.values || [])[0];
    if (value && value.type === 'AstExprIndexExpr' && value.expr && value.expr.type === 'AstExprLocal') {
      const decl = value.expr.local;
      if (params.some((p) => p.location === decl.location)) return decl;
    }
  }
  const head = params[0];
  return head && head.name === 'j' ? head : null;
}

/**
 * Rewrite one maker body: name the state slots, the state parameter and the
 * parameters used as objects. Returns the maker as source text, still with its
 * `function(...) ... end` head.
 */
function rewriteMaker(source, starts, lines, inner) {
  const [headLine, headCol] = inner.location.split(' - ')[0].split(',').map(Number);
  const base = starts[headLine] + headCol;
  let text = vmmap.textOf(lines, inner);
  if (source.slice(base, base + text.length) !== text) return nameStateOnly(source, starts, lines, inner);
  const at = (node) => {
    const [l1, c1, l2, c2] = vmmap.loc(node);
    return [starts[l1] + c1 - base, starts[l2] + c2 - base];
  };

  let stateParam = isStateParam(inner);
  const edits = [];
  // A location belongs to this maker when its span falls inside the text.
  // `expr.local` links back to the declaration, so a node reachable from the
  // body can still be declared outside it; the span is what decides.
  const inside = (location) => {
    const [l1, c1, l2, c2] = vmmap.loc({ location });
    return starts[l1] + c1 >= base && starts[l2] + c2 <= base + text.length;
  };
  const own = new Set();       // locations declared inside this maker
  vmmap.walkAst(inner, (n) => {
    if (n.type === 'AstLocal' && inside(n.location)) own.add(n.location);
    if (n.type === 'AstExprFunction') (n.args || []).forEach((a) => own.add(a.location));
  });
  // Some makers keep the state table in their OWN parameter list and read it
  // from the inner closure (`function(H) return function() ... H[107] ...`).
  // `inner` then has no state parameter and no prologue: take the free local
  // that is indexed by number most often and hand it in as `env`.
  let injectEnv = false;
  if (!stateParam) {
    const free = new Map();
    walk(inner, null, (n, parent) => {
      if (n.type !== 'AstExprLocal' || !n.local || own.has(n.local.location)) return;
      if (!parent || parent.type !== 'AstExprIndexExpr' || parent.expr !== n) return;
      if (!parent.index || parent.index.type !== 'AstExprConstantNumber') return;
      const seen = free.get(n.local.location) || { name: n.local.name, hits: 0 };
      seen.hits++;
      free.set(n.local.location, seen);
    });
    const best = [...free.entries()].sort((a, b) => b[1].hits - a[1].hits)[0];
    if (best) {
      stateParam = { type: 'AstLocal', name: best[1].name, location: best[0] };
      injectEnv = true;
    }
  }
  const taken = new Set();
  vmmap.walkAst(inner, (n) => {
    if (n.type === 'AstExprLocal' && n.local) taken.add(n.local.name);
    if (n.type === 'AstLocal') taken.add(n.name);
    if (n.type === 'AstExprGlobal') taken.add(n.global);
  });

  // Parameters used as a controller / Instance / player.
  const renamed = new Map();   // local location -> new name
  if (stateParam) renamed.set(stateParam.location, 'env');
  const paramFeatures = new Map();
  const slotOf = new Map();    // local location -> state slot index
  const prologueVars = new Map(); // slot index -> { decl, refs: [] }

  // Prologue: `local a, b = env[1], env[2]`.
  const body = inner.body.body || [];
  let prologueEnd = null;
  for (const stmt of body) {
    if (stmt.type !== 'AstStatLocal') break;
    let matched = false;
    for (let i = 0; i < (stmt.vars || []).length; i++) {
      const value = (stmt.values || [])[i];
      if (value && value.type === 'AstExprIndexExpr' && value.expr
        && value.expr.type === 'AstExprLocal' && stateParam
        && value.expr.local.location === stateParam.location
        && value.index && value.index.type === 'AstExprConstantNumber'
        && Number.isInteger(value.index.value)) {
        const slot = value.index.value;
        if (slot > 0 && !prologueVars.has(slot)) prologueVars.set(slot, { decl: stmt.vars[i], refs: [] });
        slotOf.set(stmt.vars[i].location, slot);
        matched = true;
      }
    }
    if (matched) prologueEnd = stmt;
  }

  // Usage of every slot, directly (`env[5](x)`) or through a prologue local.
  const slotUse = new Map();
  const slotFeat = (slot) => {
    if (!slotUse.has(slot)) slotUse.set(slot, feature());
    return slotUse.get(slot);
  };
  for (const [slot] of prologueVars) slotFeat(slot);
  // Classify local reads and direct `env[k]` reads by their parent node.
  walk(inner, null, (n, parent) => {
    if (n.type === 'AstExprLocal' && n.local) {
      const slot = slotOf.get(n.local.location);
      if (slot !== undefined && parent) addFeatures(slotFeat(slot), n, parent);
      return;
    }
    if (n.type === 'AstExprIndexExpr' && stateParam && n.expr && n.expr.type === 'AstExprLocal'
      && n.expr.local.location === stateParam.location && n.index
      && n.index.type === 'AstExprConstantNumber' && Number.isInteger(n.index.value)) {
      if (parent && parent.type === 'AstStatLocal' && (parent.values || []).includes(n)) return;
      addFeatures(slotFeat(n.index.value), n, parent);
    }
  });

  // Name the slots. A name never collides with a declaration already in scope.
  const slotName = new Map();
  const used = new Set(taken);
  used.add('env');
  for (const slot of [...slotUse.keys()].sort((a, b) => a - b)) {
    const guess = chooseSlotName(slotUse.get(slot));
    const base_ = guess || 'slot' + slot;
    const name = uniqueName(base_, used);
    used.add(name);
    slotName.set(slot, name);
  }

  // Parameters used as an object (`x:status(...)`, `x:IsA(...)`, `x.Character`).
  const allParams = new Map();
  const collect = (fn) => {
    for (const a of fn.args || []) allParams.set(a.location, a);
  };
  const nameFnParams = (fn) => {
    collect(fn);
    for (const arg of fn.args || []) {
      if (!/^(?:arg\d*|[A-Za-z]$|H|p|j)$/.test(arg.name)) continue;
      if (stateParam && arg.location === stateParam.location) continue;
      const feat = feature();
      walk(fn.body, null, (n, parent) => {
        if (n === arg) return;
        if (n.type === 'AstExprLocal' && n.local && n.local.location === arg.location && parent) {
          addFeatures(feat, n, parent);
        }
      });
      const methods = new Set(feat.methods);
      let name = null;
      if ([...methods].filter((m) => CONTROLLER_METHODS.has(m)).length) name = 'ctx';
      else if ([...methods].filter((m) => INSTANCE_METHODS.has(m)).length >= 2) name = 'instance';
      else if (feat.props.includes('Character') && feat.props.includes('Humanoid')) name = 'player';
      else if (methods.has('SetText')) name = 'textLabel';
      // No bigger role, so the first property or method the body touches names
      // the parameter. `arg`, `arg2`, `arg3` say nothing; `remote`, `setting`,
      // `part` say what the function was handed.
      else if (feat.props.includes('Character') || feat.props.includes('Humanoid')) name = 'player';
      else if (feat.props.includes('Value') || methods.has('GetPropertyChangedSignal')) name = 'setting';
      else if (feat.props.includes('Position') || feat.props.includes('CFrame')
        || feat.props.includes('AssemblyLinearVelocity')) name = 'part';
      else if (feat.props.includes('Health') || feat.props.includes('MaxHealth')) name = 'humanoid';
      else if (methods.has('FireServer') || methods.has('InvokeServer')
        || methods.has('FireClient') || methods.has('InvokeClient')) name = 'remote';
      else if (feat.props.includes('Mode') || feat.props.includes('MaxZoom')
        || feat.props.includes('CameraType')) name = 'camera';
      else if (feat.props.includes('Ammo') || feat.props.includes('FireRate')) name = 'weapon';
      else if (feat.props.includes('Parent') || methods.has('FindFirstChild')
        || methods.has('IsA') || methods.has('GetChildren')) name = 'object';
      else if (feat.props.includes('Text')) name = 'label';
      else if (feat.calls && !feat.props.length && !feat.methods.length) name = 'value';
      else if (!feat.props.length && !feat.methods.length) name = '_';
      if (name && !taken.has(name) && !paramFeatures.has(arg.location)) {
        paramFeatures.set(arg.location, name);
      }
    }
  };
  // The maker's own closure is the recovered function, so its parameter list is
  // the one the reader sees first: name it, not only the nested functions.
  nameFnParams(inner);
  vmmap.walkAst(inner, (fn) => {
    if (fn.type === 'AstExprFunction') nameFnParams(fn);
  });
  for (const [loc, name] of paramFeatures) {
    const arg = allParams.get(loc) || [...allLocals(inner)].find((a) => a.location === loc);
    if (!arg) continue;
    if (used.has(name)) {
      const alt = uniqueName(name, used);
      if (!alt) continue;
      used.add(alt);
      renamed.set(loc, alt);
    } else {
      used.add(name);
      renamed.set(loc, name);
    }
  }

  // A direct `env[k]` read is replaced whole, so the `env` inside it must not
  // get its own edit: `env[1]` -> `callback`, not `callback` + `env` on top.
  const skip = new Set();
  walk(inner, null, (n, parent) => {
    if (n.type !== 'AstExprIndexExpr' || !stateParam || !n.expr || n.expr.type !== 'AstExprLocal'
      || n.expr.local.location !== stateParam.location || !n.index
      || n.index.type !== 'AstExprConstantNumber' || !Number.isInteger(n.index.value)) return;
    if (parent && parent.type === 'AstStatLocal' && (parent.values || []).includes(n)) return;
    if (!slotName.has(n.index.value)) return;
    const [s, e] = at(n.expr);
    skip.add(s + ':' + e);
  });

  // Rename declared locals (state parameter, prologue slots, chosen params).
  const decls = new Map();
  for (const [slot, info] of prologueVars) decls.set(info.decl.location, slotName.get(slot));
  for (const [loc, name] of renamed) decls.set(loc, name);
  vmmap.walkAst(inner, (n) => {
    if (n.type === 'AstLocal' && decls.has(n.location)) {
      const [s, e] = at(n);
      if (text.slice(s, e) === n.name) edits.push([s, e, decls.get(n.location)]);
    }
  });
  vmmap.walkAst(inner, (n) => {
    if (n.type === 'AstExprLocal' && n.local && decls.has(n.local.location)) {
      const [s, e] = at(n);
      if (skip.has(s + ':' + e)) return;
      if (text.slice(s, e) === n.local.name) edits.push([s, e, decls.get(n.local.location)]);
    }
  });

  // Direct `state[k]` reads: to the slot name, and declare the slot if the
  // prologue never bound it.
  const missing = new Set();
  walk(inner, null, (n, parent) => {
    if (n.type !== 'AstExprIndexExpr' || !stateParam || !n.expr || n.expr.type !== 'AstExprLocal'
      || n.expr.local.location !== stateParam.location || !n.index
      || n.index.type !== 'AstExprConstantNumber' || !Number.isInteger(n.index.value)) return;
    if (parent && parent.type === 'AstStatLocal' && (parent.values || []).includes(n)) return;
    const slot = n.index.value;
    const name = slotName.get(slot);
    if (!name) return;
    if (!prologueVars.has(slot)) missing.add(slot);
    const [s, e] = at(n);
    edits.push([s, e, name]);
  });
  // Secondary environment tables: a local the maker keeps outside the closure
  // and the closure indexes by number (`H[107]`). Hand each one in as `env2`,
  // `env3`, and name its direct slot reads.
  const injected = injectEnv ? ['env'] : [];
  const freeTables = new Map();
  walk(inner, null, (n, parent) => {
    if (n.type !== 'AstExprLocal' || !n.local || own.has(n.local.location)) return;
    if (!parent || parent.type !== 'AstExprIndexExpr' || parent.expr !== n) return;
    if (!parent.index || parent.index.type !== 'AstExprConstantNumber') return;
    if (stateParam && n.local.location === stateParam.location) return;
    const rec = freeTables.get(n.local.location) || { name: n.local.name, hits: 0 };
    rec.hits++;
    freeTables.set(n.local.location, rec);
  });
  let extra = 0;
  for (const [loc, rec] of [...freeTables].sort((a, b) => b[1].hits - a[1].hits).slice(0, 3)) {
    const envName = uniqueName('env' + (extra + 2), used);
    extra++;
    if (!envName) continue;
    used.add(envName);
    injected.push(envName);
    const bound = new Set();   // slots bound to a local by a prologue statement
    vmmap.walkAst(inner, (n) => {
      if (n.type !== 'AstStatLocal') return;
      for (const v of n.values || []) {
        if (v && v.type === 'AstExprIndexExpr' && v.expr && v.expr.type === 'AstExprLocal'
          && v.expr.local.location === loc && v.index && v.index.type === 'AstExprConstantNumber') bound.add(v.index.value);
      }
    });
    const reads = new Map();   // slot -> feature
    walk(inner, null, (n, parent) => {
      if (n.type !== 'AstExprIndexExpr' || !n.expr || n.expr.type !== 'AstExprLocal'
        || n.expr.local.location !== loc || !n.index
        || n.index.type !== 'AstExprConstantNumber' || !Number.isInteger(n.index.value)) return;
      if (parent && parent.type === 'AstStatLocal' && (parent.values || []).includes(n)) return;
      if (bound.has(n.index.value)) return;
      if (!reads.has(n.index.value)) reads.set(n.index.value, feature());
      addFeatures(reads.get(n.index.value), n, parent);
    });
    const names = new Map();
    for (const slot of [...reads.keys()].sort((a, b) => a - b)) {
      const name = uniqueName(chooseSlotName(reads.get(slot)) || 'slot' + slot, used);
      used.add(name);
      names.set(slot, name);
    }
    walk(inner, null, (n, parent) => {
      if (n.type !== 'AstExprIndexExpr' || !n.expr || n.expr.type !== 'AstExprLocal'
        || n.expr.local.location !== loc || !n.index
        || n.index.type !== 'AstExprConstantNumber' || !Number.isInteger(n.index.value)) return;
      if (parent && parent.type === 'AstStatLocal' && (parent.values || []).includes(n)) return;
      if (bound.has(n.index.value)) return;
      const [s, e] = at(n);
      const [a, b] = at(n.expr);
      skip.add(a + ':' + b);
      edits.push([s, e, names.get(n.index.value)]);
    });
    vmmap.walkAst(inner, (n) => {
      if (n.type !== 'AstExprLocal' || !n.local || n.local.location !== loc) return;
      const [s, e] = at(n);
      if (skip.has(s + ':' + e)) return;
      if (text.slice(s, e) === n.local.name) edits.push([s, e, envName]);
    });
  }
  if (injected.length) {
    // `function(arg)` -> `function(env, arg)`: the state table is a real
    // parameter of the recovered function, as it was of the maker.
    const open = text.indexOf('(');
    if (open >= 0) {
      const tail = (inner.args || []).length ? ', ' : '';
      edits.push([open + 1, open + 1, injected.join(', ') + tail]);
    }
  }
  if (missing.size) {
    const decls_ = [...missing].sort((a, b) => a - b)
      .map((slot) => `local ${slotName.get(slot)} = env[${slot}]`).join(';');
    // Luau rejects an empty statement, so never emit `;;` or a leading `;`.
    // After the prologue: step past its own `;`, add one only when missing.
    // Otherwise: insert at the start of the first statement, which needs none.
    let anchor;
    let lead = '';
    if (prologueEnd) {
      anchor = at(prologueEnd)[1];
      while (text[anchor] === ' ' || text[anchor] === '\t') anchor++;
      if (text[anchor] === ';') anchor++;
      else if (text[anchor - 1] !== ';') lead = ';';
    } else {
      anchor = at(body[0] || inner)[0];
    }
    edits.push([anchor, anchor, lead + decls_ + ';']);
  }

  // The same declaration is reachable through every reference (`expr.local`
  // links back to the AstLocal), so one span can be queued many times.
  const seen = new Set();
  edits.sort((a, b) => b[0] - a[0] || b[1] - a[1]);
  const ident = /[A-Za-z0-9_]/;
  for (const [s, e, str] of edits) {
    const key = s + ':' + e;
    if (seen.has(key)) continue;
    seen.add(key);
    // The chunk is minified (`H[13]or H[14]`): a new name next to a word would
    // fuse into one identifier, so keep a separator on either side.
    let rep = str;
    if (rep && ident.test(rep[0]) && s > 0 && ident.test(text[s - 1])) rep = ' ' + rep;
    if (rep && ident.test(rep[rep.length - 1]) && ident.test(text[e] || '')) rep += ' ';
    text = text.slice(0, s) + rep + text.slice(e);
  }
  return text.trim();
}

function* allLocals(inner) {
  let found = [];
  vmmap.walkAst(inner, (n) => {
    if (n.type === 'AstExprFunction') {
      for (const arg of n.args || []) found.push(arg);
    }
  });
  yield* found;
}

// Fallback: only rename the state parameter, as before.
function nameStateOnly(source, starts, lines, inner) {
  const stateParam = isStateParam(inner);
  if (!stateParam) return vmmap.textOf(lines, inner).trim();
  const [headLine, headCol] = inner.location.split(' - ')[0].split(',').map(Number);
  const base = starts[headLine] + headCol;
  let text = vmmap.textOf(lines, inner);
  const spans = [stateParam.location];
  vmmap.walkAst(inner, (n) => {
    if (n.type === 'AstExprLocal' && n.local && n.local.location === stateParam.location) spans.push(n.location);
  });
  const abs = [...new Set(spans)].map((loc) => {
    const [l1, c1, l2, c2] = vmmap.loc({ location: loc });
    return [starts[l1] + c1 - base, starts[l2] + c2 - base];
  }).sort((x, y) => y[0] - x[0]);
  for (const [s, e] of abs) {
    if (text.slice(s, e) !== stateParam.name) continue;
    text = text.slice(0, s) + 'env' + text.slice(e);
  }
  return text.trim();
}

/**
 * A short function name taken from the function's own body: the drawing or
 * Instance it makes, the field it drives, the words in its messages.
 */
function pickFunctionName(text, used) {
  const scores = new Map();
  const add = (word, weight) => {
    if (!word) return;
    const name = camel(word);
    if (!name || name.length < 3 || name.length > 28) return;
    if (STOP_NAME.has(name) || STOP_NAME.has(word)) return;
    scores.set(name, (scores.get(name) || 0) + weight);
  };
  for (const m of text.matchAll(/([.:])([A-Za-z_]\w{2,27})/g)) add(m[2], 3);
  for (const m of text.matchAll(/["']([^"'\n]{2,60})["']/g)) {
    for (const word of m[1].split(/[^A-Za-z]+/)) add(word, 1);
  }
  for (const m of text.matchAll(/Instance\.new\("(\w+)"\)/g)) add('create ' + m[1], 8);
  for (const m of text.matchAll(/Drawing\.new\("(\w+)"\)/g)) add('draw ' + m[1], 6);
  if (!scores.size) return null;
  const ranked = [...scores.entries()]
    .sort((a, b) => b[1] - a[1] || a[0].localeCompare(b[0]))
    .map(([name]) => name);
  for (const name of ranked) {
    if (!used.has(name)) return name;
  }
  // Every single word is taken: join two, so a hundred functions do not all
  // fall back to `fn<n>`.
  const head = ranked.slice(0, 8);
  for (let i = 0; i < head.length; i++) {
    for (let j = i + 1; j < head.length; j++) {
      const name = head[i] + head[j][0].toUpperCase() + head[j].slice(1);
      if (name.length <= 32 && !used.has(name)) return name;
    }
  }
  return null;
}

module.exports = { rewriteMaker, pickFunctionName, camel, chooseSlotName };
