--!strict
local Feedback = {}
function Feedback.new()
    local generation = 0
    local pending: number? = nil
    local state = {}
    function state.invalidate()
        generation += 1
        pending = nil
    end
    function state.begin(id: number): number
        state.invalidate()
        pending = id
        return generation
    end
    function state.accept(id: number, token: number): boolean
        if pending ~= id or generation ~= token then return false end
        state.invalidate()
        return true
    end
    function state.timeout(token: number): boolean
        if pending == nil or generation ~= token then return false end
        state.invalidate()
        return true
    end
    return state
end
return Feedback
