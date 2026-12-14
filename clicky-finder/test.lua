-- Run from the repo root: lua clicky-finder/test.lua
CLICKY_FINDER_TEST = true
package.loaded.mq = {}
local M = dofile('clicky-finder/init.lua')

local function eq(a, b, what) assert(a == b, what .. ': ' .. tostring(a) .. ' ~= ' .. tostring(b)) end

-- FNV-1a 64 known answers
eq(M.fnv(''), 0xcbf29ce484222325, 'fnv empty')
eq(M.fnv('a'), 0xaf63dc4c8601ec8c, 'fnv a')

-- every entry is a hex string under a 16-digit key; the data is not readable
local n = 0
for k, v in pairs(M.data) do
    n = n + 1
    assert(k:match('^%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x$'), 'key ' .. k)
    assert(v:match('^%x+$') and #v % 2 == 0, 'payload of ' .. k)
end
assert(n >= 400, 'entries: ' .. n)

-- decodes the real entries of two zones, and rejects a zone with none
for _, z in ipairs({ 'poknowledge', 'bazaar' }) do
    local x, y, zz, name = M.lookup(z)
    assert(x and y and zz and name and #name > 0, 'decode ' .. z)
    local x2 = M.lookup(z:upper()) -- the zone name is case-insensitive
    eq(x2, x, 'case')
end
-- the kind letter: a made-up zone with a roaming and a fixed entry
local function enc(zone, plain)
    local ks, t = M.keystream(zone), {}
    for i = 1, #plain do t[#t + 1] = string.format('%02x', plain:byte(i) ~ ks()) end
    M.data[M.zone_key(zone)] = table.concat(t)
end
enc('testzone_a', 'r|0|0|0|A Test Wand')
enc('testzone_b', 'k|-12.5|300|7.25|Another Wand')
local rx, _, _, rn, roams = M.lookup('testzone_a')
assert(rx == 0 and rn == 'A Test Wand' and roams == true, 'roaming entry')
local fx, fy, fz, fname, froams = M.lookup('testzone_b')
assert(fx == -12.5 and fy == 300 and fz == 7.25 and fname == 'Another Wand' and froams == false, 'fixed entry')
eq(M.lookup('notazone'), nil, 'unknown zone')
eq(M.lookup(nil), nil, 'nil zone')
print('ok: ' .. n .. ' entries')
