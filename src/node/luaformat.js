'use strict';

// A small Luau source formatter. It splits statements, indents blocks and
// keeps strings and comments byte for byte. It never renames or drops a token,
// so `tokenize(format(src))` and `tokenize(src)` have the same values.

const KEYWORDS = new Set([
  'and', 'break', 'continue', 'do', 'else', 'elseif', 'end', 'false', 'for',
  'function', 'if', 'in', 'local', 'nil', 'not', 'or', 'repeat', 'return',
  'then', 'true', 'until', 'while',
]);

const OPS = [
  '...', '..=', '//=', '::', '->', '..', '//', '==', '~=', '<=', '>=',
  '+=', '-=', '*=', '/=', '%=', '^=', '+', '-', '*', '/', '%', '^', '#',
  '<', '>', '=', '(', ')', '{', '}', '[', ']', ';', ':', ',', '.', '&', '|', '~',
];

const BINARY = new Set([
  '=', '+=', '-=', '*=', '/=', '%=', '^=', '..=', '//=', '+', '*', '/', '//',
  '%', '^', '..', '==', '~=', '<=', '>=', '<', '>', '&', '|', '~',
]);

const UNARY_BEFORE = new Set([
  '=', '+=', '-=', '*=', '/=', '%=', '^=', '(', '{', '[', ',', ';', 'return',
  'then', 'do', 'else', 'and', 'or', 'not', '..', 'in', 'until', 'by',
]);

function tokenize(src) {
  const out = [];
  const n = src.length;
  let i = 0;

  function longBracketAt(at) {
    if (src[at] !== '[') return null;
    let j = at + 1;
    while (src[j] === '=') j++;
    if (src[j] !== '[') return null;
    return { open: j - at + 1, close: ']' + '='.repeat(j - at - 1) + ']' };
  }

  while (i < n) {
    const c = src[i];
    if (c === ' ' || c === '\t' || c === '\r' || c === '\n') { i++; continue; }

    if (c === '-' && src[i + 1] === '-') {
      const lb = longBracketAt(i + 2);
      if (lb) {
        const end = src.indexOf(lb.close, i + 2 + lb.open);
        const stop = end < 0 ? n : end + lb.close.length;
        out.push({ t: 'comment', v: src.slice(i, stop) });
        i = stop;
        continue;
      }
      let j = src.indexOf('\n', i);
      if (j < 0) j = n;
      out.push({ t: 'comment', v: src.slice(i, j).replace(/\s+$/, '') });
      i = j;
      continue;
    }

    const lb = longBracketAt(i);
    if (lb) {
      const end = src.indexOf(lb.close, i + lb.open);
      const stop = end < 0 ? n : end + lb.close.length;
      out.push({ t: 'str', v: src.slice(i, stop) });
      i = stop;
      continue;
    }

    if (c === '"' || c === "'") {
      let j = i + 1;
      while (j < n) {
        if (src[j] === '\\') { j += 2; continue; }
        if (src[j] === c) { j++; break; }
        j++;
      }
      out.push({ t: 'str', v: src.slice(i, j) });
      i = j;
      continue;
    }

    if (/[0-9]/.test(c) || (c === '.' && /[0-9]/.test(src[i + 1] || ''))) {
      const m = /^(?:0[xX][0-9a-fA-F]*(?:\.[0-9a-fA-F]*)?(?:[pP][+-]?\d+)?|(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?)/
        .exec(src.slice(i));
      if (m) { out.push({ t: 'num', v: m[0] }); i += m[0].length; continue; }
    }

    if (/[A-Za-z_]/.test(c)) {
      const m = /^[A-Za-z_][A-Za-z0-9_]*/.exec(src.slice(i));
      const w = m[0];
      out.push({ t: KEYWORDS.has(w) ? 'kw' : 'name', v: w });
      i += w.length;
      continue;
    }

    let op = null;
    for (const cand of OPS) {
      if (src.startsWith(cand, i)) { op = cand; break; }
    }
    if (op) { out.push({ t: 'op', v: op }); i += op.length; continue; }
    out.push({ t: 'op', v: c });
    i++;
  }
  return out;
}

function isValue(tok) {
  return !!tok && (tok.t === 'name' || tok.t === 'num' || tok.t === 'str');
}

const STARTS_STATEMENT = new Set(['local', 'return', 'break', 'continue', 'if', 'for', 'while', 'repeat']);
const INLINE_AFTER_END = new Set([')', ']', '}', ',', ';', ':', '.', '(', '=']);

function format(src, unit = '\t') {
  const toks = tokenize(src);
  const lines = [];
  let cur = '';
  let indent = 0;
  let paren = 0;
  let depth = 0;
  const blocks = [];
  const parenIsFunc = new Set();
  // Luau if-expressions (`local x = if a then b else c`) are not statements:
  // their `then` / `else` stay inline and must not change the indent. Each
  // entry is the bracket depth at which the `if` was seen.
  const ifExpr = [];
  let pendingFunc = null;
  let prev = null;

  const trimEnd = () => { cur = cur.replace(/[ \t]+$/, ''); };
  const flush = () => {
    trimEnd();
    // A VM nest can be 60 levels deep; past this width more tabs stop helping.
    if (cur) lines.push(unit.repeat(Math.max(0, Math.min(indent, 12))) + cur);
    cur = '';
  };
  // Never collapse spaces across `cur`: a string token may hold two spaces.
  const push = (s, space) => {
    if (space && cur && !/[ (.[{:]$/.test(cur)) cur += ' ';
    cur += s;
  };
  const needSpace = (s) => {
    if (!cur) return false;
    const last = cur[cur.length - 1];
    if (/[A-Za-z0-9_"'}\])]/.test(last) && /^[A-Za-z0-9_"'({[]/.test(s)) return true;
    return false;
  };

  for (let i = 0; i < toks.length; i++) {
    const tok = toks[i];
    const next = toks[i + 1];
    const v = tok.v;

    if (tok.t === 'comment') {
      if (cur) push(v, true); else cur = v;
      if (!v.startsWith('--[')) flush();
      prev = tok;
      continue;
    }

    if (tok.t === 'str' || tok.t === 'num' || tok.t === 'name') {
      push(v, needSpace(v));
      prev = tok;
      continue;
    }

    if (tok.t === 'kw') {
      if (v === 'function') {
        push('function', needSpace('f'));
        pendingFunc = paren;
        prev = tok;
        continue;
      }
      if (v === 'if' && cur) {
        // Mid-expression: an if-expression, not a statement.
        ifExpr.push({ depth, then: false, else: false });
        push('if', true);
        prev = tok;
        continue;
      }
      if (v === 'if' || v === 'for' || v === 'while') {
        if (cur) flush();
        push(v, false);
        prev = tok;
        continue;
      }
      if (v === 'local' || v === 'return' || v === 'break' || v === 'continue') {
        if (cur) flush();
        push(v, false);
        prev = tok;
        continue;
      }
      // Nested if-expressions nest without brackets (`if a then if b then X
      // else Y else Z`), so the `then` / `else` that belongs to a marker is
      // the nearest one at this depth still waiting for it, not always the top.
      const pick = (needThen) => {
        for (let i = ifExpr.length - 1; i >= 0; i--) {
          const e = ifExpr[i];
          if (e.depth !== depth) continue;
          if (needThen ? !e.then : e.then && !e.else) return e;
        }
        return null;
      };
      if (v === 'then') {
        // Each if-expression owns one `then`; any later `then` at the same
        // depth belongs to the statement whose condition it is.
        const inner = pick(true);
        if (inner) {
          inner.then = true;
          push('then', true);
          prev = tok;
          continue;
        }
        push('then', true);
        flush();
        indent++;
        blocks.push('if');
        prev = tok;
        continue;
      }
      if (v === 'elseif') {
        const open = pick(true);
        if (open) {
          open.then = true;
          push('elseif', true);
          prev = tok;
          continue;
        }
        flush();
        if (blocks[blocks.length - 1] === 'if') indent--;
        push('elseif', false);
        prev = tok;
        continue;
      }
      if (v === 'else') {
        const open = pick(false);
        if (open) {
          open.else = true;
          push('else', true);
          prev = tok;
          continue;
        }
        flush();
        if (blocks[blocks.length - 1] === 'if') indent--;
        push('else', false);
        flush();
        indent++;
        blocks.push('if');
        prev = tok;
        continue;
      }
      if (v === 'do') {
        push('do', true);
        flush();
        indent++;
        blocks.push('do');
        prev = tok;
        continue;
      }
      if (v === 'end') {
        flush();
        if (blocks.length) { blocks.pop(); indent--; }
        push('end', false);
        if (!next || !(next.t === 'op' && INLINE_AFTER_END.has(next.v))
          && !(next.t === 'kw' && (next.v === 'else' || next.v === 'elseif' || next.v === 'until'))) {
          flush();
        }
        prev = tok;
        continue;
      }
      if (v === 'repeat') {
        if (cur) flush();
        push('repeat', false);
        flush();
        indent++;
        blocks.push('repeat');
        prev = tok;
        continue;
      }
      if (v === 'until') {
        flush();
        if (blocks[blocks.length - 1] === 'repeat') { blocks.pop(); indent--; }
        push('until', false);
        prev = tok;
        continue;
      }
      if (v === 'and' || v === 'or' || v === 'in' || v === 'not') {
        push(v, true);
        if (v !== 'not') cur += ' ';
        prev = tok;
        continue;
      }
      if (v === 'true' || v === 'false' || v === 'nil') {
        push(v, needSpace(v));
        prev = tok;
        continue;
      }
      push(v, true);
      prev = tok;
      continue;
    }

    // operators
    if (v === ';' || v === ',' || v === ')' || v === ']' || v === '}') {
      // A bracket or statement boundary at or above the `if` closes any
      // if-expression opened inside it.
      while (ifExpr.length && ifExpr[ifExpr.length - 1].depth >= depth) ifExpr.pop();
    }
    if (v === '(') {
      const isFuncParams = pendingFunc === paren;
      pendingFunc = null;
      paren++;
      depth++;
      if (isFuncParams) parenIsFunc.add(paren);
      // calls and parameter lists hug their callee: f(x), function(x)
      const space = !!prev && prev.t === 'kw' && prev.v !== 'function'
        && prev.v !== 'local' && prev.v !== 'not' ? true : false;
      push('(', space);
      prev = tok;
      continue;
    }
    if (v === ')') {
      const closesFunc = parenIsFunc.has(paren);
      if (closesFunc) parenIsFunc.delete(paren);
      paren--;
      depth--;
      cur += ')';
      if (closesFunc) {
        flush();
        indent++;
        blocks.push('func');
      }
      prev = tok;
      continue;
    }
    if (v === ']' || v === '}') { depth--; cur += v; prev = tok; continue; }
    if (v === '[') { depth++; push('[', false); prev = tok; continue; }
    if (v === '{') { depth++; push('{', !!prev && (prev.t === 'kw' || prev.v === '=') && !/[ ({[]$/.test(cur)); prev = tok; continue; }
    if (v === ',') { cur += ','; cur += ' '; prev = tok; continue; }
    if (v === ';') { cur += ';'; flush(); prev = tok; continue; }
    if (v === '.' || v === ':') { cur += v; prev = tok; continue; }
    if (v === '..') { trimEnd(); push('..', true); cur += ' '; prev = tok; continue; }
    if (v === '-') {
      const unary = !prev || (prev.t === 'op' && UNARY_BEFORE.has(prev.v))
        || (prev.t === 'kw' && UNARY_BEFORE.has(prev.v));
      if (unary) { push('-', needSpace('-')); }
      else { trimEnd(); push('-', true); cur += ' '; }
      prev = tok;
      continue;
    }
    if (v === '#' || v === '~') {
      push(v, needSpace(v));
      prev = tok;
      continue;
    }
    if (BINARY.has(v)) {
      trimEnd();
      push(v, true);
      cur += ' ';
      prev = tok;
      continue;
    }
    push(v, needSpace(v));
    prev = tok;
  }

  flush();
  return lines.join('\n') + '\n';
}

function tokenValues(src) {
  return tokenize(src).map((t) => t.v);
}

module.exports = { format, tokenize, tokenValues, KEYWORDS };
