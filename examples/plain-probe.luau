-- Plain Luau script used to exercise the harness/behaviour-trace path
-- (no obfuscation wrapper, so detect() classifies it as `generic`).
local total = 0
local parts = {}
for i = 1, 5 do
    total = total + i
    parts[#parts + 1] = tostring(i)
end
print("total", total, table.concat(parts, ","))
local t = { Name = "probe", Count = total }
print(t.Name, t.Count, #parts)
return total
