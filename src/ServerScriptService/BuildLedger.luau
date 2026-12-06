--!strict
local Ledger = {}
function Ledger.new(limit: number)
    local cells: {[string]: number} = {}
    local quarantined: {[string]: any} = {}
    local counts: {[number]: number} = {}
    local grants: {[number]: {[number]: boolean}} = {}
    local state = {}
    function state.setCollaborator(owner: number, guest: number, allowed: boolean): boolean
        if owner == guest then return false end
        if allowed then
            local group = grants[owner] or {}
            group[guest] = true
            grants[owner] = group
        elseif grants[owner] then
            grants[owner][guest] = nil
        end
        return true
    end
    function state.canEdit(owner: number, actor: number): boolean
        return owner == actor or (grants[owner] ~= nil and grants[owner][actor] == true)
    end
    function state.ownerOf(id: string): number?
        return cells[id]
    end
    function state.canRecolor(actor: number, id: string): boolean
        return cells[id] == actor and quarantined[id] == nil
    end
    function state.count(owner: number): number
        return counts[owner] or 0
    end
    function state.canPlace(owner: number, id: string): boolean
        return cells[id] == nil and state.count(owner) < limit
    end
    function state.place(owner: number, id: string): boolean
        if not state.canPlace(owner, id) then return false end
        cells[id] = owner
        counts[owner] = state.count(owner) + 1
        return true
    end
    -- Only the owner can export these cells; collaboration grants do not transfer ownership.
    function state.ownedCells(owner: number): {string}
        local ids = {}
        for id, actual in pairs(cells) do
            if actual == owner and quarantined[id] == nil then table.insert(ids, id) end
        end
        table.sort(ids)
        return ids
    end
    -- Reserve all destination cells or none. Call only after server spatial checks.
    function state.placeBatch(owner: number, ids: {string}): boolean
        local n = #ids
        if n == 0 or state.count(owner) + n > limit then return false end
        local seen = {}
        local count = 0
        for index, id in pairs(ids) do
            if type(index) ~= "number" or index % 1 ~= 0 or index < 1 or index > n then return false end
            if type(id) ~= "string" or id == "" or seen[id] or cells[id] ~= nil then return false end
            seen[id] = true
            count += 1
        end
        if count ~= n then return false end
        for _, id in ipairs(ids) do cells[id] = owner end
        counts[owner] = state.count(owner) + n
        return true
    end
    -- Recovery token is server-only and binds release to this exact reservation.
    function state.quarantine(owner: number, id: string): any
        if cells[id] ~= owner or quarantined[id] ~= nil then return nil end
        local token = {}
        quarantined[id] = token
        return token
    end
    function state.releaseQuarantine(owner: number, id: string, token: any): boolean
        if token == nil or cells[id] ~= owner or quarantined[id] ~= token then return false end
        quarantined[id] = nil
        cells[id] = nil
        counts[owner] = state.count(owner) - 1
        return true
    end
    function state.remove(owner: number, id: string): boolean
        local actual = cells[id]
        if actual == nil or quarantined[id] ~= nil or not state.canEdit(actual, owner) then return false end
        cells[id] = nil
        counts[actual] = state.count(actual) - 1
        return true
    end
    function state.revokeGrants(owner: number)
        grants[owner] = nil
        for _, group in pairs(grants) do group[owner] = nil end
    end
    function state.clear(owner: number): {string}
        local removed = {}
        for id, current in pairs(cells) do
            if current == owner and quarantined[id] == nil then
                cells[id] = nil
                table.insert(removed, id)
            end
        end
        state.revokeGrants(owner)
        counts[owner] = state.count(owner) - #removed
        if counts[owner] == 0 then counts[owner] = nil end
        return removed
    end
    return state
end
return Ledger
