--!strict
-- Server-only transaction. Adapter callbacks must not yield.
local Copy = {}
function Copy.execute(ledger: any, owner: number, entries: {any}, adapter: any): boolean
    local ids = {}
    for _, entry in ipairs(entries) do
        local id = string.format("%d:%d:%d", entry.x, entry.y, entry.z)
        if not adapter.canPlace(entry, id) then return false end
        table.insert(ids, id)
    end
    if not ledger.placeBatch(owner, ids) then return false end
    local staged = {}
    local ok = pcall(function()
        for i, entry in ipairs(entries) do
            local piece = adapter.create(entry, owner)
            assert(piece ~= nil, "missing staged piece")
            staged[i] = piece
        end
        for i, piece in ipairs(staged) do
            adapter.publish(piece, ids[i])
        end
    end)
    if not ok then
        for i = #staged, 1, -1 do
            adapter.discard(staged[i], ids[i])
        end
        for _, id in ipairs(ids) do
            ledger.remove(owner, id)
        end
        return false
    end
    return true
end
return Copy
