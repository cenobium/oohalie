-- This file was protected using Luraph Obfuscator v15.1 [https://lura.ph/]
-- Synthetic v15.1 sample. Not a real Luraph output: it reproduces the two
-- container shapes the v15.1 path in src/node/vmmap.js has to hook.
--
--   1. sephal-era maker: the dispatcher closure is assigned to a captured
--      upvalue as the maker's LAST statement  -> maker-assign hook.
--   2. dispatch-local proto: the dispatcher decodes its own proto as the first
--      local of its body -> `mode = "dispatch_local"` fallback hook.
--
-- Run: node src/node/cli.js examples/dispatcher-v15_1.luau --detect
--      node src/node/cli.js examples/dispatcher-v15_1.luau --no-devirt

local bit32 = bit32
local constpool = {
    [1] = bit32.bxor,
    [2] = string.byte,
    [3] = table.concat,
    [4] = math.floor,
    [5] = buffer.readu8,
}

-- Shape 1: maker assigns the VM closure to a captured upvalue, last statement.
local vm_shared
local function make(proto, state)
    local ops = proto[1]
    local keys = proto[2] or {}
    local limit = #ops
    vm_shared = function(...)
        local pc = 1
        while true do local op = (ops[pc]); if op == 1 then return select("#", ...) end
            if op == 2 then pc = pc + 1 elseif op == 3 then pc = pc + keys[pc] else return pc end
            if pc > limit then return pc end
        end
    end
end

-- Shape 2: the proto is decoded inside the dispatcher's own first locals.
local function bootstrap(seed, unpacker)
    return function(...)
        local P, W = unpacker(seed), 1
        local V = P[1]
        repeat local y = (V[W]);
            if y == 1 then W = W + 1 elseif y == 2 then W = W + P[2] else break end
        until false
        return P
    end
end

local function decode_chunk(blob)
    local out = {}
    for i = 1, #blob do out[i] = string.char(bit32.bxor(string.byte(blob, i), 0x5a)) end
    return table.concat(out)
end

local proto = { { 1, 2, 3 }, { 1, 2, -1 }, 4 }
make(proto, {})(1, 2)
bootstrap(proto, function(seed) return seed end)()
local _ = decode_chunk("\31\40\53")
return setmetatable({}, { __index = function(_, k) return constpool[k] end })
