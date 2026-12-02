--!strict
-- Server-only transaction. Adapter callbacks must not yield.
local Copy = {}
function Copy.execute(ledger: any, owner: number, entries: {any}, adapter: any): (boolean, {string}?)
    local ids = {}
    local preflightOk, allowed = pcall(function()
    for _, entry in ipairs(entries) do
        local id = string.format("%d:%d:%d", entry.x, entry.y, entry.z)
        if not adapter.canPlace(entry, id) then return false end
        table.insert(ids, id)
    end
    return #ids > 0
    end)
    if not preflightOk or not allowed then return false end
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
        local failures = {}
        local retained = {}
        for i = #staged, 1, -1 do
            local cleaned, result = pcall(adapter.discard, staged[i], ids[i])
            if not cleaned or result == false then
                retained[ids[i]] = true
                table.insert(failures, "discard:" .. ids[i])
            end
        end
        for _, id in ipairs(ids) do
            -- Keep the cell reserved if physical cleanup failed; never allow overlap.
            if not retained[id] then
                local released, result = pcall(ledger.remove, owner, id)
                if not released or result == false then
                    table.insert(failures, "release:" .. id)
                end
            end
        end
        return false, failures
    end
    return true
end
return Copy
