local Adapter = require("../src/ServerScriptService/CreationPhysicalAdapter")
local index = {}
local clear = true
local destroyOK = true
local unindexOK = true
local destroys = 0
local adapter = Adapter.new({
    lookup = function(id) return index[id] end,
    isClear = function() return clear end,
    allocate = function(entry, owner) return {entry = entry, owner = owner} end,
    attach = function(piece, id) index[id] = piece end,
    destroy = function() destroys += 1; return destroyOK end,
    unindex = function(id, piece) if unindexOK and index[id] == piece then index[id] = nil end end,
})
assert(adapter.canPlace({}, "a"))
clear = false
assert(not adapter.canPlace({}, "a"))
clear = true
local piece = adapter.create({}, 42)
assert(piece.owner == 42)
adapter.publish(piece, "a")
assert(index.a == piece and not adapter.canPlace({}, "a"))
local other = adapter.create({}, 43)
assert(not pcall(adapter.publish, other, "a"))
destroyOK = false
assert(not adapter.discard(piece, "a") and index.a == piece)
destroyOK = true
unindexOK = false
assert(not adapter.discard(piece, "a") and index.a == piece)
local before = destroys
unindexOK = true
assert(adapter.discard(piece, "a") and index.a == nil)
assert(destroys == before, "successful destruction must not repeat")
assert(not adapter.discard(piece, "a"))
assert(not adapter.discard({}, "a"))
assert(adapter.discard(other, "a"))
print("Creation physical adapter regressions passed")
