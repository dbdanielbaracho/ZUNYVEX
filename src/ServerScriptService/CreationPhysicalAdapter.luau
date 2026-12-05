--!strict
-- Adapter for CreationCopy; callbacks must not yield. No client input.
local Adapter = {}
function Adapter.new(ops: any): any
    -- Weak keys avoid retaining successfully published pieces after removal.
    local staged: {[any]: boolean} = setmetatable({}, {__mode = "k"})
    local destroyed: {[any]: boolean} = setmetatable({}, {__mode = "k"})
    return {
        physicalState = function(piece: any, id: string): any
            return if ops.physicalState then ops.physicalState(piece, id) else nil
        end,
        canPlace = function(entry: any, id: string): boolean
            return ops.lookup(id) == nil and ops.isClear(entry) == true
        end,
        create = function(entry: any, owner: number): any
            local piece = ops.allocate(entry, owner)
            assert(piece ~= nil, "allocation failed")
            staged[piece] = true
            return piece
        end,
        publish = function(piece: any, id: string)
            assert(staged[piece], "unknown staged piece")
            assert(ops.lookup(id) == nil, "occupied cell")
            ops.attach(piece, id)
            assert(ops.lookup(id) == piece, "attachment not indexed")
        end,
        discard = function(piece: any, id: string): boolean
            if not staged[piece] then return false end
            -- Destroy first; retain index and reservation on failure.
            if not destroyed[piece] then
                if ops.destroy(piece) ~= true then return false end
                destroyed[piece] = true
            end
            if ops.lookup(id) == piece then
                ops.unindex(id, piece)
            end
            if ops.lookup(id) == piece then return false end
            staged[piece] = nil
            destroyed[piece] = nil
            return true
        end,
    }
end
return Adapter
