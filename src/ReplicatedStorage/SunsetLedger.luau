--!strict
local Sunset = {}
export type Progress = {character: unknown, count: number}
export type State = {[number]: Progress}
function Sunset.new(): State
    return {}
end
function Sunset.reset(s: State, user: number)
    s[user] = nil
end
function Sunset.touch(s: State, user: number, character: unknown, gate: number): boolean
    if user ~= user or math.abs(user) == math.huge or user % 1 ~= 0 or character == nil or gate % 1 ~= 0 or gate < 1 or gate > 4 then return false end
    local progress = s[user]
    if not progress or progress.character ~= character then
        if gate ~= 1 then return false end
        progress = {character=character,count=0}
        s[user] = progress
    end
    if gate ~= progress.count + 1 then return false end
    progress.count = gate
    return true
end
function Sunset.finish(s: State, user: number, character: unknown): boolean
    local progress = s[user]
    if not progress or character == nil or progress.character ~= character or progress.count ~= 4 then return false end
    s[user] = nil
    return true
end
return Sunset
