--!strict
-- Session-only offer authorization. Server supplies snapshots and trusted clock.
local Offers = {}
function Offers.new(ttl: number)
    local pending: {[number]: {owner: number, guest: number, expires: number, payload: string}} = {}
    local serial = 0
    local state = {}
    function state.revoke(owner: number, guest: number)
        for id, offer in pairs(pending) do
            if offer.owner == owner and offer.guest == guest then pending[id] = nil end
        end
    end
    function state.clear(user: number)
        for id, offer in pairs(pending) do
            if offer.owner == user or offer.guest == user then pending[id] = nil end
        end
    end
    function state.issue(owner: number, guest: number, payload: string, now: number): number?
        if owner == guest or #payload == 0 or #payload > 16384 then return nil end
        for id, offer in pairs(pending) do
            if now >= offer.expires then pending[id] = nil end
        end
        -- One outstanding offer per sender, limiting memory and stale invitations.
        for id, offer in pairs(pending) do
            if offer.owner == owner then pending[id] = nil end
        end
        serial += 1
        pending[serial] = {owner=owner, guest=guest, payload=payload, expires=now+ttl}
        return serial
    end
    function state.respond(actor: number, id: number, accept: boolean, now: number): string?
        local offer = pending[id]
        if not offer or offer.guest ~= actor then return nil end
        pending[id] = nil
        if now >= offer.expires or not accept then return nil end
        return offer.payload
    end
    return state
end
return Offers
