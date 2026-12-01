--!strict
local Codec = require("../src/ServerScriptService/BuildPersistence")
local function piece(x: number, y: number, z: number, color: string)
    return {x=x,y=y,z=z,color=color}
end
local valid = {piece(-104,4,104,"Sky"),piece(0,44,0,"Mint")}
local encoded = assert(Codec.encode(valid))
local decoded = assert(Codec.decode(encoded))
assert(#decoded == 2 and decoded[1].x == -104 and decoded[2].color == "Mint")
assert(Codec.encode({}) ~= nil)
assert(Codec.encode({piece(0,4,0,"Sky"),piece(0,4,0,"Pink")}) == nil)
for _, entry in ipairs({piece(1,4,0,"Sky"),piece(108,4,0,"Sky"),piece(0,0,0,"Sky"),piece(0,48,0,"Sky"),piece(0,4,0,"Invalid"),piece(0/0,4,0,"Sky"),piece(math.huge,4,0,"Sky")}) do
    assert(Codec.encode({entry}) == nil)
end
local many = {}
for i=1,80 do
    table.insert(many,piece((i%20)*4,4,math.floor(i/20)*4,"Gold"))
end
assert(Codec.encode(many) ~= nil)
table.insert(many,piece(-4,4,0,"Gold"))
assert(Codec.encode(many) == nil)
assert(Codec.decode({version=2,pieces={}}) == nil)
assert(Codec.decode({version=1,pieces={{0,4,0,"Sky",true}}}) == nil)
assert(Codec.decode({version=1,pieces={[2]={0,4,0,"Sky"}}}) == nil)
print("BuildPersistence spec passed")

local ledger = require("../src/ServerScriptService/BuildLedger").new(80)
assert(ledger.place(1,"0:4:0"))
assert(ledger.place(1,"4:8:0"))
assert(ledger.place(2,"8:4:0"))
assert(ledger.setCollaborator(2,1,true))
local cells = {["0:4:0"]=piece(0,4,0,"Sky"),["4:8:0"]=piece(4,8,0,"Mint"),["8:4:0"]=piece(8,4,0,"Gold")}
local function read(id) return cells[id] end
local snapshot = assert(Codec.captureOwned(ledger,1,read))
assert(#snapshot.pieces == 2)
assert(snapshot.pieces[2][4] == "Mint")
assert(Codec.captureOwned(ledger,3,read) == nil)
cells["0:4:0"].color = "Pink"
assert(snapshot.pieces[1][4] == "Sky")
local moved = assert(Codec.translate(snapshot,12,8,-4))
assert(moved[1].x == 12 and moved[1].y == 8 and moved[1].z == -4)
assert(moved[2].x == 16 and moved[2].y == 12 and moved[2].color == "Mint")
assert(snapshot.pieces[1][1] == 0)
assert(Codec.translate(snapshot,104,4,0) == nil)
assert(Codec.translate(snapshot,0,44,0) == nil)
assert(Codec.translate(snapshot,1,4,0) == nil)
assert(Codec.translate(snapshot,0/0,4,0) == nil)
assert(Codec.translate({version=1,pieces={}},0,4,0) == nil)
assert(Codec.captureOwned(ledger,1,function() return nil end) == nil)
assert(Codec.captureOwned(ledger,1,function() return piece(8,4,0,"Sky") end) == nil)
print("Creation snapshot and translation regressions passed")
