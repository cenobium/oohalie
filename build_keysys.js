'use strict';

// Build nobulem.luau: the key screen with every Luarmor check removed, plus the
// real script (the Luraph VM chunk and the bytecode buffer it was called with).
// Also writes /tmp/real_test.luau: the payload alone, to run under the mock.

const fs = require('fs');
const path = require('path');
const { tokenize } = require(path.join(process.cwd(), 'src/node/luaformat'));

const KEY = 'dumps/dumps/stage_late_5_luarmor.lua';
const CHUNK = process.env.DIRECT === '1' ? 'nobulem_direct.luau' : 'dumps/dumps/stage_1_plain.lua';
const BUFFER = 'dumps/dumps/dump_chunk3_arg1.bin';
const DIRECT = process.env.DIRECT === '1';
const OUT = DIRECT ? 'nobulem_full.luau' : 'nobulem.luau';

const ALPHABET = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';

function b64(buf) {
  let out = '';
  for (let i = 0; i < buf.length; i += 3) {
    const a = buf[i];
    const b = buf[i + 1];
    const c = buf[i + 2];
    out += ALPHABET[a >> 2];
    out += ALPHABET[((a & 3) << 4) | ((b || 0) >> 4)];
    out += b === undefined ? '=' : ALPHABET[((b & 15) << 2) | ((c || 0) >> 6)];
    out += c === undefined ? '=' : ALPHABET[c & 63];
  }
  return out;
}

const DECODER = `local BASE64_ALPHABET = "${ALPHABET}"
local BASE64_LOOKUP = {}
for index = 1, #BASE64_ALPHABET do
    BASE64_LOOKUP[string.byte(BASE64_ALPHABET, index)] = index - 1
end

local function DecodeBase64(text)
    local out = table.create and table.create(#text * 3 // 4) or {}
    local count, acc, bits = 0, 0, 0
    for index = 1, #text do
        local value = BASE64_LOOKUP[string.byte(text, index)]
        if value then
            acc = acc * 64 + value
            bits = bits + 6
            if bits >= 8 then
                bits = bits - 8
                local shift = 2 ^ bits
                count = count + 1
                out[count] = string.char(acc // shift % 256)
                acc = acc % shift
            end
        end
    end
    return table.concat(out, "", 1, count)
end
`;

function stripComments(src) {
  const toks = tokenize(src);
  let out = '';
  let pos = 0;
  for (const tok of toks) {
    const at = src.indexOf(tok.v, pos);
    if (at < 0) throw new Error('token not found: ' + JSON.stringify(tok.v.slice(0, 40)));
    if (tok.t === 'comment') {
      out += src.slice(pos, at);
      if (tok.v.startsWith('--[')) out += '\n';
    } else {
      out += src.slice(pos, at) + tok.v;
    }
    pos = at + tok.v.length;
  }
  out += src.slice(pos);
  return out
    .split('\n')
    .map((line) => line.replace(/[ \t]+$/, ''))
    .join('\n')
    .replace(/\n{3,}/g, '\n\n')
    .replace(/^\n+/, '');
}

function replaceOnce(src, from, to) {
  const i = src.indexOf(from);
  if (i < 0) throw new Error('anchor not found:\n' + from.slice(0, 120));
  if (src.indexOf(from, i + 1) >= 0) throw new Error('anchor not unique:\n' + from.slice(0, 120));
  return src.slice(0, i) + to + src.slice(i + from.length);
}

function cut(src, from, to, keep = '') {
  const i = src.indexOf(from);
  if (i < 0) throw new Error('cut start not found:\n' + from.slice(0, 120));
  const j = src.indexOf(to, i);
  if (j < 0) throw new Error('cut end not found:\n' + to.slice(0, 120));
  return src.slice(0, i) + keep + src.slice(j + to.length);
}

let key = fs.readFileSync(KEY, 'utf8');

key = replaceOnce(key,
  'local RawScriptId = LoaderConfig.LuarmorScriptId and tostring(LoaderConfig.LuarmorScriptId) or ""\n\nlocal InvalidScriptId = not PreviewMode and (#RawScriptId ~= 32 or not RawScriptId:match("^[0-9a-fA-F]+$"))',
  'local RawScriptId = "local"');

key = replaceOnce(key,
  '    LuarmorScriptId = RawScriptId,\n    LuarmorSdkUrl = "https://sdkapi-public.luarmor.net/library.lua",',
  '    ScriptId = RawScriptId,');
key = key.replace(/config\.LuarmorScriptId/g, 'config.ScriptId');

key = cut(key, '    Links = {\n', '        },\n    },\n',
  '    Links = {\n        [12] = {},\n        [24] = {},\n    },\n');

key = replaceOnce(key,
  'local function SetKeyGlobals(key)\n    _G.ScriptKey = key\n    _G.script_key = key\n    local env = getgenv()\n    env.ScriptKey = key\n    env.script_key = key\n    env.Key = key\nend',
  'local function SetKeyGlobals(key)\n'
  + '    local scriptKey = key\n'
  + '    if type(scriptKey) == "string" and #scriptKey < 32 and scriptKey:match("^%\w+$") then\n'
  + '        scriptKey = scriptKey .. string.rep("0", 32 - #scriptKey)\n'
  + '    end\n'
  + '    _G.ScriptKey = scriptKey\n'
  + '    _G.script_key = scriptKey\n'
  + '    local env = getgenv()\n'
  + '    env.ScriptKey = scriptKey\n'
  + '    env.script_key = scriptKey\n'
  + '    env.Key = scriptKey\n'
  + 'end');

key = replaceOnce(key,
  'local function IsValidKeyFormat(key)\n    return type(key) == "string" and #key == 32 and key:match("^%a+$") ~= nil\nend',
  'local function IsValidKeyFormat(key)\n    return type(key) == "string" and #key >= 1 and #key <= 128\nend');

key = replaceOnce(key,
  'local function ExtractKey(text)\n    text = tostring(text or "")\n    for run in text:gmatch("%a+") do\n        if #run == 32 then return run end\n    end\n    return (text:gsub("%s", ""))\nend',
  'local function ExtractKey(text)\n    return (tostring(text or ""):gsub("%s", ""))\nend');

key = cut(key, 'local KeyMessages = {', '}\n\nlocal CachedSdk = nil\n', 'local CachedSdk = nil\n');

key = cut(key, 'local CachedSdk = nil\n', 'local function GetExecutorName()',
  'local function CheckOnce(key)\n'
  + '    if type(key) ~= "string" or key == "" then\n'
  + '        return { ok = false, kind = "rejected", message = "Enter a key." }\n'
  + '    end\n'
  + '    return { ok = true, neverExpires = true }\n'
  + 'end\n\n'
  + 'local function CheckKey(key)\n'
  + '    return CheckOnce(key)\n'
  + 'end\n\n'
  + 'local function GetExecutorName()');

key = replaceOnce(key,
  'if InvalidScriptId then\n    Notify(GameName .. " isn\'t set up on Luarmor yet, so no key can work here.", "error", 10)\n    return\nend\n\n',
  '');

key = replaceOnce(key,
  '        sdk.script_id = config.ScriptId\n'
  + '        local ok, err\n'
  + '        for attempt = 1, 4 do\n'
  + '            ok, err = pcall(sdk.load_script)\n'
  + '            if ok or getgenv().NobulemKeySystemClosed ~= true then break end\n'
  + '            if attempt < 4 then task.wait(attempt * 2) end\n'
  + '        end\n',
  '        local ok, err = pcall(RunMain)\n');

const tailAt = key.indexOf('local providedKey = ProvidedKey()');
if (tailAt < 0) throw new Error('tail not found');
key = key.slice(0, tailAt) + 'OpenWindow()\n';
key = stripComments(key);

const chunk = fs.readFileSync(CHUNK, 'latin1').replace(/\n+$/, '');
if (!DIRECT && !chunk.endsWith(':am(...);')) throw new Error('chunk does not end with the entry call');
const bufferB64 = b64(fs.readFileSync(BUFFER));

function fenceFor(text) {
  for (const size of [1, 2, 3, 4, 5]) {
    const close = ']' + '='.repeat(size) + ']';
    if (!text.includes(close)) return { open: '[' + '='.repeat(size) + '[', close };
  }
  throw new Error('no fence');
}

const payload = DECODER
  + '\nlocal MAIN_SCRIPT = ' + fenceFor(chunk).open + '\n'
  + chunk + '\n' + fenceFor(chunk).close + '\n\n'
  + 'local MAIN_BUFFER = DecodeBase64(' + fenceFor(bufferB64).open + '\n'
  + bufferB64 + '\n' + fenceFor(bufferB64).close + ')\n\n'
  + 'local firstMissingGlobal = nil\n'
  + 'local nilReads = {}\n'
  + 'local createSeen = nil\n\n'
  + 'local function BuildScriptEnv(original)\n'
  + '    local root = getgenv()\n'
  + '    if type(original) ~= "table" then original = _G end\n'
  + '    return setmetatable({}, {\n'
  + '        __index = function(_, key)\n'
  + '            local value = root[key]\n'
  + '            if value == nil then value = original[key] end\n'
  + '            if value == nil then value = _G[key] end\n'
  + '            if value == nil and type(key) == "string" then\n'
  + '                firstMissingGlobal = key\n'
  + '                if #nilReads < 12 then nilReads[#nilReads + 1] = key end\n'
  + '            end\n'
  + '            return value\n'
  + '        end,\n'
  + '        __newindex = function(_, key, value)\n'
  + '            root[key] = value\n'
  + '            original[key] = value\n'
  + '        end,\n'
  + '    })\n'
  + 'end\n\n'
  + 'local function PrepareGlobals()\n'
  + '    local root = getgenv()\n'
  + '    if type(root.checkcaller) ~= "function" then\n'
  + '        root.checkcaller = function() return true end\n'
  + '        _G.checkcaller = root.checkcaller\n'
  + '    end\n'
  + '    if type(root.getnamecallmethod) ~= "function" then\n'
  + '        root.getnamecallmethod = function() return "" end\n'
  + '        _G.getnamecallmethod = root.getnamecallmethod\n'
  + '    end\n'
  + '    if type(root.getgenv) ~= "function" then\n'
  + '        root.getgenv = function() return root end\n'
  + '    end\n'
  + '    if type(root.getrenv) ~= "function" then\n'
  + '        root.getrenv = function() return _G end\n'
  + '    end\n'
  + '    if type(root.math_floor_precision) ~= "function" then\n'
  + '        root.math_floor_precision = function(value, precision)\n'
  + '            local factor = 10 ^ (precision or 0)\n'
  + '            return math.floor(value * factor) / factor\n'
  + '        end\n'
  + '        _G.math_floor_precision = root.math_floor_precision\n'
  + '    end\n'
  + '    if type(table) == "table" and type(table.create) == "function" and not rawget(root, "NobulemTableCompat") then\n'
  + '        root.NobulemTableCompat = true\n'
  + '        local realTable = table\n'
  + '        root.table = setmetatable({\n'
  + '            create = function(size, value)\n'
  + '                createSeen = "table.create " .. type(size) .. " " .. tostring(size)\n'
  + '                if type(size) ~= "number" or size ~= size or size < 0 or size > 8388608 then size = 0 end\n'
  + '                return realTable.create(size, value)\n'
  + '            end,\n'
  + '        }, { __index = realTable })\n'
  + '    end\n'
  + '    if type(buffer) == "table" and type(buffer.create) == "function" and not rawget(root, "NobulemBufferCompat") then\n'
  + '        root.NobulemBufferCompat = true\n'
  + '        local realBuffer = buffer\n'
  + '        root.buffer = setmetatable({\n'
  + '            create = function(size)\n'
  + '                createSeen = "buffer.create " .. type(size) .. " " .. tostring(size)\n'
  + '                if type(size) ~= "number" or size ~= size or size < 0 or size > 67108864 then size = 0 end\n'
  + '                return realBuffer.create(size)\n'
  + '            end,\n'
  + '        }, { __index = realBuffer })\n'
  + '    end\n'
  + '    if type(bit32) == "table" and type(bit32.bxor) == "function" and not rawget(root, "NobulemBitCompat") then\n'
  + '        root.NobulemBitCompat = true\n'
  + '        local realBxor = bit32.bxor\n'
  + '        root.bit32 = setmetatable({\n'
  + '            bxor = function(...)\n'
  + '                local total = select("#", ...)\n'
  + '                for index = 1, total do\n'
  + '                    local value = select(index, ...)\n'
  + '                    if type(value) ~= "number" then\n'
  + '                        xorTrace = ("bxor arg " .. index .. " " .. type(value) .. " " .. tostring(value) .. debug.traceback()):sub(1, 1200)\n'
  + '                        break\n'
  + '                    end\n'
  + '                end\n'
  + '                return realBxor(...)\n'
  + '            end,\n'
  + '        }, { __index = bit32 })\n'
  + '    end\n'
  + '    if type(root.loadstring) == "function" and not rawget(root, "NobulemLoadHook") then\n'
  + '        root.NobulemLoadHook = true\n'
  + '        local realLoad = loadstring\n'
  + '        srcLog = ""\n'
  + '        root.loadstring = function(source, chunkname)\n'
  + '            local text = type(source) == "string" and source or ""\n'
  + '            srcLog = srcLog .. " load:" .. #text\n'
  + '            return realLoad(source, chunkname)\n'
  + '        end\n'
  + '        _G.loadstring = root.loadstring\n'
  + '    end\n'
  + 'end\n\n'
  + 'local function GuiRoots()\n'
  + '    local roots = {}\n'
  + '    local ok, core = pcall(function()\n'
  + '        return gethui and gethui() or game:GetService("CoreGui")\n'
  + '    end)\n'
  + '    if ok and core then roots[#roots + 1] = core end\n'
  + '    local ok2, gui = pcall(function()\n'
  + '        local player = game:GetService("Players").LocalPlayer\n'
  + '        return player and player:FindFirstChild("PlayerGui")\n'
  + '    end)\n'
  + '    if ok2 and gui then roots[#roots + 1] = gui end\n'
  + '    return roots\n'
  + 'end\n\n'
  + 'local function SnapshotGui()\n'
  + '    local set = {}\n'
  + '    for _, root in ipairs(GuiRoots()) do\n'
  + '        local ok, kids = pcall(function() return root:GetChildren() end)\n'
  + '        if ok then\n'
  + '            for _, child in ipairs(kids) do set[child] = true end\n'
  + '        end\n'
  + '    end\n'
  + '    return set\n'
  + 'end\n\n'
  + 'local function ClearNewGui(before)\n'
  + '    for _, root in ipairs(GuiRoots()) do\n'
  + '        local ok, kids = pcall(function() return root:GetChildren() end)\n'
  + '        if ok then\n'
  + '            for _, child in ipairs(kids) do\n'
  + '                if not before[child] and (child:IsA("ScreenGui") or child:IsA("BillboardGui")) then\n'
  + '                    pcall(function() child:Destroy() end)\n'
  + '                end\n'
  + '            end\n'
  + '        end\n'
  + '    end\n'
  + 'end\n\n'
  + 'local function StubFor(err)\n'
  + '    local text = tostring(err or "")\n'
  + '    if text:find("attempt to call", 1, true) then\n'
  + '        return function(...) return ... end\n'
  + '    end\n'
  + '    if text:find("attempt to index", 1, true) then\n'
  + '        return setmetatable({}, { __index = function() return 0 end })\n'
  + '    end\n'
  + '    if text:find("size out of range", 1, true)\n'
  + '        or text:find("number expected", 1, true)\n'
  + '        or text:find("arithmetic", 1, true) then\n'
  + '        return 0\n'
  + '    end\n'
  + '    if text:find("string expected", 1, true) then\n'
  + '        return ""\n'
  + '    end\n'
  + '    return function(...) return ... end\n'
  + 'end\n\n'
  + 'local function RunMain()\n'
  + '    PrepareGlobals()\n'
  + '    local loader = loadstring or load\n'
  + '    local chunk, err = loader(MAIN_SCRIPT)\n'
  + '    if not chunk then error("main script: " .. tostring(err), 0) end\n'
  + '    local original = nil\n'
  + '    if getfenv then\n'
  + '        local ok, env = pcall(getfenv, chunk)\n'
  + '        if ok and type(env) == "table" then original = env end\n'
  + '    end\n'
  + '    local env = BuildScriptEnv(original)\n'
  + '    if setfenv then\n'
  + '        local ok = pcall(setfenv, chunk, env)\n'
  + '        if not ok then firstMissingGlobal = nil end\n'
  + '    end\n'
  + '    local data = buffer and buffer.fromstring and buffer.fromstring(MAIN_BUFFER) or MAIN_BUFFER\n'
  + '    local entry = chunk(data)\n'
  + '    if type(entry) ~= "function" then\n'
  + '        return entry\n'
  + '    end\n'
  + '    local before = SnapshotGui()\n'
  + '    nilReads = {}\n'
  + '    createSeen = nil\n'
  + '    local ok, result = xpcall(entry, function(e) return tostring(e) .. " TRACE:" .. debug.traceback("", 2) end)\n'
  + '    if not ok then\n'
  + '        ClearNewGui(before)\n'
  + '        local parts = {}\n'
  + '        if #nilReads > 0 then\n'
  + '            parts[#parts + 1] = "nil: " .. table.concat(nilReads, ",")\n'
  + '        end\n'
  + '        if xorTrace then parts[#parts + 1] = xorTrace end\n'
  + '        if srcLog then parts[#parts + 1] = srcLog end\n'
  + '        if createSeen then\n'
  + '            parts[#parts + 1] = "create got " .. createSeen\n'
  + '        end\n'
  + '        local flat = {}\n'
  + '        for index = 1, #parts do\n'
  + '            local part = parts[index]\n'
  + '            flat[index] = type(part) == "string" and part or ("<" .. type(part) .. ">")\n'
  + '        end\n'
  + '        local hint = #flat > 0 and (" [" .. table.concat(flat, " | ") .. "]") or ""\n'
  + '        error(tostring(result) .. hint, 0)\n'
  + '    end\n'
  + '    return result\n'
  + 'end\n\n';

let directPayload = payload;
if (DIRECT) {
  const f = fenceFor(chunk);
  directPayload = 'local MAIN_SCRIPT = ' + f.open + '\n' + chunk + '\n' + f.close + '\n\n'
    + 'local function RunMain()\n'
    + '    local loader = loadstring or load\n'
    + '    local chunk, err = loader(MAIN_SCRIPT)\n'
    + '    if not chunk then error("main script: " .. tostring(err), 0) end\n'
    + '    return chunk()\n'
    + 'end\n\n';
}
fs.writeFileSync(OUT, directPayload + key, 'utf8');
fs.writeFileSync('real_test.lua', directPayload + '\nlocal ok, err = pcall(RunMain)\n'
  + 'print("PROBE ok=" .. tostring(ok) .. " err=" .. tostring(err))\n', 'utf8');

console.log('wrote', OUT, (payload + key).length, 'bytes');
console.log('wrote real_test.lua', fs.statSync('real_test.lua').size, 'bytes');
console.log('chunk', chunk.length, 'buffer b64', bufferB64.length);
