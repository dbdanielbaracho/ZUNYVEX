local Retention = require("../src/ServerScriptService/CopyRecoveryRetention")
local Queue = require("../src/ServerScriptService/CopyRecoveryQueue")
local function run()
    local c = Retention.new(1, 1, 1, Queue)
    local id = assert(c.reserve())
    assert(c.reserve() == nil)
    local calls = 0
    assert(c.retain(id, function()
        calls += 1
        return calls == 2, {}
    end, 0))
    assert(not c.complete(id))
    assert(c.step(1, 1) == 1)
    assert(c.state(id) == "held" and c.count() == 1)
    assert(c.step(100, 1) == 0 and calls == 1)
    assert(c.reserve() == nil)
    assert(c.retry(id, 100))
    assert(not c.retry(id, 100))
    assert(c.step(101, 1) == 1)
    assert(c.count() == 0 and c.state(id) == nil)
    local nextId = assert(c.reserve())
    assert(nextId ~= id and not c.complete(id))
    assert(c.complete(nextId) and c.count() == 0)
end

run()
print("Copy recovery retention regressions passed")
