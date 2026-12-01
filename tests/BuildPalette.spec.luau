local Palette = require("../src/ReplicatedStorage/BuildPalette")
assert(#Palette.entries == 4)
local names = {"Sky", "Pink", "Gold", "Mint"}
for i, entry in ipairs(Palette.entries) do
    assert(entry.name == names[i])
    assert(Palette.match(entry.r/255, entry.g/255, entry.b/255) == i)
    assert(Palette.match(entry.r/255 + 0.001, entry.g/255, entry.b/255) == i)
    assert(table.isfrozen(entry))
end
assert(table.isfrozen(Palette.entries))
assert(table.isfrozen(Palette))
assert(Palette.match(0, 0, 0) == nil)
assert(Palette.match(1, 1, 1) == nil)
assert(Palette.match(0/0, 0, 0) == nil)
assert(Palette.match(math.huge, 0, 0) == nil)
for i = 1, #Palette.entries do
    local nextIndex = Palette.cycle(i, 1)
    local previousIndex = Palette.cycle(i, -1)
    assert(nextIndex == (if i == 4 then 1 else i + 1))
    assert(previousIndex == (if i == 1 then 4 else i - 1))
    assert(Palette.cycle(nextIndex, -1) == i)
    assert(Palette.cycle(previousIndex, 1) == i)
end
print("Palette navigation: 16 assertions passed")
print("BuildPalette spec passed")
