--!strict
-- Adapter for CreationCopy; callbacks must not yield. No client input.
local Adapter = {}
function Adapter.new(ops: any): any
    local staged: {[any]: boolean} = {}
    return {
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
            if ops.destroy(piece) ~= true then return false end
            if ops.lookup(id) == piece then
                ops.unindex(id, piece)
            end
            if ops.lookup(id) == piece then return false end
            staged[piece] = nil
            return true
        end,
    }
end
return Adapter
