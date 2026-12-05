--!strict
-- Server-only transaction. Adapter callbacks must not yield.
local Copy = {}
function Copy.execute(ledger: any, owner: number, entries: {any}, adapter: any): (boolean, {string}?, (() -> (boolean, {string}))?, (() -> boolean)?)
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
        local pending: {any} = {}
        for i, id in ipairs(ids) do
            local token = assert(ledger.quarantine(owner, id), "missing rollback reservation")
            pending[i] = {id = id, token = token, piece = staged[i]}
        end
        -- Snapshot only unresolved pieces; unrelated world changes cannot wake a held ticket.
        local previous: {[any]: any} = {}
        local function changed(): boolean
            local dirty = false
            for _, item in ipairs(pending) do
                if item.piece ~= nil and adapter.physicalState then
                    local observed, current = pcall(adapter.physicalState, item.piece, item.id)
                    -- Failed or absent observations are not physical evidence.
                    -- Preserve the last successful baseline across transient errors.
                    if observed and current ~= nil then
                        if previous[item] ~= nil and previous[item] ~= current then dirty = true end
                        previous[item] = current
                    end
                end
            end
            return dirty
        end
        local function reconcile(): (boolean, {string})
            local failures = {}
            for i = #pending, 1, -1 do
                local item = pending[i]
                if item.piece ~= nil then
                    local cleaned, result = pcall(adapter.discard, item.piece, item.id)
                    if cleaned and result ~= false then
                        item.piece = nil
                    else
                        table.insert(failures, "discard:" .. item.id)
                    end
                end
                if item.piece == nil then
                    local released, result = pcall(ledger.releaseQuarantine, owner, item.id, item.token)
                    if released and result == true then
                        table.remove(pending, i)
                    else
                        table.insert(failures, "release:" .. item.id)
                    end
                end
            end
            return #pending == 0, failures
        end
        local done, failures = reconcile()
        changed()
        return false, failures, if done then nil else reconcile, if done then nil else changed
    end
    return true
end
return Copy
