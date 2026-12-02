local Ledger = require("../src/ServerScriptService/BuildLedger")
local s = Ledger.new(80)
assert(s.place(1,"shared"))
assert(not s.place(2,"shared"))
assert(not s.remove(2,"shared"))
assert(s.count(1)==1 and s.count(2)==0)
assert(s.place(2,"other"))
for i=1,79 do assert(s.place(1,tostring(i))) end
assert(s.count(1)==80)
assert(not s.place(1,"overflow"))
assert(s.remove(1,"shared"))
assert(not s.remove(1,"shared"))
assert(s.place(2,"shared"))
assert(s.place(1,"replacement"))
assert(#s.clear(1)==80)
assert(s.count(1)==0 and s.count(2)==2)
assert(s.place(1,"replacement"))
assert(not s.place(1,"shared"))
assert(#s.clear(1)==1)
assert(#s.clear(1)==0)
local c = Ledger.new(3)
assert(c.place(1,"a") and c.place(1,"b") and c.place(2,"c"))
assert(not c.remove(2,"a"))
assert(c.setCollaborator(1,2,true))
assert(not c.setCollaborator(1,1,true))
assert(c.ownerOf("a")==1)
assert(not c.remove(3,"a"))
assert(not c.remove(1,"c"))
assert(c.remove(2,"a"))
assert(c.count(1)==1 and c.count(2)==1)
assert(c.setCollaborator(1,2,false))
assert(not c.remove(2,"b"))
assert(c.setCollaborator(1,2,true))
c.clear(2)
assert(not c.remove(2,"b"))
assert(c.setCollaborator(1,2,true))
c.clear(1)
assert(c.place(1,"new"))
assert(not c.remove(2,"new"))
local paint = Ledger.new(1)
assert(not paint.canRecolor(1,"empty"))
assert(paint.place(1,"block"))
assert(paint.canRecolor(1,"block"))
assert(not paint.canRecolor(2,"block"))
assert(paint.setCollaborator(1,2,true))
assert(not paint.canRecolor(2,"block"))
assert(paint.count(1)==1 and paint.count(2)==0)
assert(not paint.canPlace(1,"extra"))
assert(paint.remove(1,"block"))
assert(not paint.canRecolor(1,"block"))
assert(paint.place(2,"block"))
assert(not paint.canRecolor(1,"block"))
assert(paint.canRecolor(2,"block"))
print("BuildLedger spec passed")


local Offers = require("../src/ServerScriptService/CreationOffers")
local offers = Offers.new(30)
assert(offers.issue(1,1,"snapshot",0) == nil)
assert(offers.issue(1,2,"",0) == nil)
local id = assert(offers.issue(1,2,"snapshot",0))
assert(offers.respond(3,id,true,1) == nil)
assert(offers.respond(2,id,true,1) == "snapshot")
assert(offers.respond(2,id,true,2) == nil)
id = assert(offers.issue(1,2,"snapshot",0))
assert(offers.respond(2,id,false,1) == nil)
assert(offers.respond(2,id,true,2) == nil)
id = assert(offers.issue(1,2,"snapshot",0))
assert(offers.respond(2,id,true,30) == nil)
id = assert(offers.issue(1,2,"snapshot",0))
offers.revoke(1,2)
assert(offers.respond(2,id,true,1) == nil)
id = assert(offers.issue(1,2,"snapshot",0))
offers.clear(2)
assert(offers.respond(2,id,true,1) == nil)
id = assert(offers.issue(1,2,"old",0))
local newer = assert(offers.issue(1,3,"new",1))
assert(offers.respond(2,id,true,2) == nil)
assert(offers.respond(3,newer,true,2) == "new")
print("Creation offer authorization regressions passed")

local batch = Ledger.new(4)
assert(batch.place(1,"b") and batch.place(1,"a"))
assert(batch.setCollaborator(1,2,true))
assert(#batch.ownedCells(2)==0)
local snapshot = batch.ownedCells(1)
assert(#snapshot==2 and snapshot[1]=="a" and snapshot[2]=="b")
snapshot[1]="changed"
assert(batch.ownedCells(1)[1]=="a")
assert(not batch.placeBatch(2,{}))
assert(not batch.placeBatch(2,{"c","a"}))
assert(batch.count(2)==0 and batch.ownerOf("c")==nil)
assert(not batch.placeBatch(2,{"c","c"}))
assert(not batch.placeBatch(2,{"c",""}))
assert(not batch.placeBatch(2,{"c","d","e","f","g"}))
assert(batch.count(2)==0)
assert(batch.placeBatch(2,{"c","d"}))
assert(batch.count(2)==2 and batch.ownerOf("c")==2)
assert(batch.count(1)==2 and batch.ownerOf("a")==1)
assert(not batch.placeBatch(2,{"e","f","g"}))
assert(batch.ownerOf("e")==nil and batch.count(2)==2)
assert(#batch.clear(2)==2 and batch.count(1)==2)
print("Creation copy ledger preflight regressions passed")

local Copy = require("../src/ServerScriptService/CreationCopy")
local entries = {{x=1,y=2,z=3},{x=4,y=5,z=6}}
local function fixture(mode)
    local l = Ledger.new(4)
    assert(l.place(1,"original"))
    local published, discarded = {}, {}
    local created = 0
    local a = {
        canPlace = function()
            if mode == "preflight" then error("preflight") end
            return mode ~= "collision"
        end,
        create = function(entry, owner)
            created += 1
            if mode == "create" and created == 2 then error("create") end
            assert(owner == 2)
            return {x=entry.x}
        end,
        publish = function(piece, id)
            published[id] = piece
            if mode == "publish" or mode == "discard" then
                if id == "4:5:6" then error("publish") end
            end
        end,
        discard = function(piece, id)
            discarded[id] = true
            if mode == "discard" and id == "4:5:6" then error("discard") end
            published[id] = nil
        end,
    }
    return l,a,published,discarded
end
local l,a,p = fixture("success")
assert(Copy.execute(l,2,entries,a))
assert(l.count(2)==2 and l.ownerOf("original")==1)
assert(p["1:2:3"] and p["4:5:6"])
for _, mode in ipairs({"preflight","collision","create","publish"}) do
    local ledger, adapter, physical = fixture(mode)
    assert(not Copy.execute(ledger,2,entries,adapter))
    assert(ledger.count(2)==0 and ledger.ownerOf("original")==1)
    assert(next(physical)==nil)
end
local ledger, adapter, physical, discarded = fixture("discard")
local ok, failures, recover = Copy.execute(ledger,2,entries,adapter)
assert(not ok and failures and #failures==1 and failures[1]=="discard:4:5:6")
assert(discarded["1:2:3"] and discarded["4:5:6"])
assert(physical["1:2:3"]==nil and ledger.ownerOf("original")==1)
-- Failed physical cleanup must retain the reservation until reconciliation.
assert(physical["4:5:6"] ~= nil and ledger.ownerOf("4:5:6")==2)
assert(ledger.ownerOf("1:2:3")==nil and ledger.count(2)==1)
assert(not ledger.place(3,"4:5:6"))
assert(recover ~= nil)
assert(not ledger.remove(2,"4:5:6"))
assert(ledger.setCollaborator(2,3,true))
assert(not ledger.remove(3,"4:5:6"))
assert(not ledger.canRecolor(2,"4:5:6"))
assert(#ledger.ownedCells(2)==0)
assert(#ledger.clear(2)==0 and ledger.count(2)==1)
assert(not ledger.releaseQuarantine(2,"4:5:6",{}))
assert(not recover())
adapter.discard = function(_, id) physical[id] = nil end
assert(recover())
assert(ledger.count(2)==0 and physical["4:5:6"]==nil)
assert(ledger.place(3,"4:5:6"))
assert(recover() and ledger.ownerOf("4:5:6")==3)
print("Creation copy reconciliation regressions passed")
local emptyLedger, emptyAdapter = fixture("success")
assert(not Copy.execute(emptyLedger,2,{},emptyAdapter))
assert(not Copy.execute(emptyLedger,2,{entries[1],entries[1]},emptyAdapter))
assert(emptyLedger.count(2)==0)
print("Creation copy transaction regressions passed")

local RecoveryQueue = require("../src/ServerScriptService/CopyRecoveryQueue")
local q = RecoveryQueue.new(2, 3, 2)
local attempts = 0
local function flaky()
    attempts += 1
    if attempts == 1 then error("temporary") end
    return attempts == 3, {}
end
assert(q.enqueue(flaky, 0))
assert(q.enqueue(function() return true, {} end, 0))
assert(not q.enqueue(flaky, 0))
assert(q.step(1, 2)==0)
assert(q.step(2, 1)==1 and attempts==1 and q.count()==2)
assert(q.step(2, 1)==1 and q.count()==1)
assert(q.step(3, 2)==0)
assert(q.step(4, 2)==1 and attempts==2)
assert(q.step(7, 2)==0)
assert(q.step(8, 2)==1 and attempts==3 and q.count()==0)
local exhaustedQueue = RecoveryQueue.new(1, 1, 1)
local callback = function() return false, {"discard"} end
assert(exhaustedQueue.enqueue(callback, 0))
local processed, exhausted = exhaustedQueue.step(1, 1)
assert(processed==1 and #exhausted==1 and exhausted[1].recover==callback)
assert(exhaustedQueue.count()==0)
print("Copy recovery queue regressions passed")
