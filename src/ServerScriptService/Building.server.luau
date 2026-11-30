--!strict
-- Reconstructed server entrypoint: shared, session-only creative building.
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Config = require(RS:WaitForChild("GameConfig")).Build
local Codec = require(script.Parent:WaitForChild("BuildPersistence"))
local function folder(parent: Instance, name: string): Folder
    local existing = parent:FindFirstChild(name)
    if existing then assert(existing:IsA("Folder")); return existing end
    local f = Instance.new("Folder"); f.Name = name; f.Parent = parent; return f
end
local remotes = folder(RS, "ZunyvexRemotes")
local function remote(name: string): RemoteEvent
    local existing = remotes:FindFirstChild(name)
    if existing then assert(existing:IsA("RemoteEvent")); return existing end
    local r = Instance.new("RemoteEvent"); r.Name = name; r.Parent = remotes; return r
end
local request = remote("BuildRequest")
local result = remote("BuildResult")
local share = remote("BuildShareRequest")
local shareResult = remote("BuildShareResult")
local shareNotice = remote("BuildShareNotice")
local builds = folder(workspace, "ZunyvexBuilds")
local BuildPalette = require(RS:WaitForChild("BuildPalette"))
local colors = {}
for _, entry in ipairs(BuildPalette.entries) do
    colors[entry.name] = Color3.fromRGB(entry.r, entry.g, entry.b)
end
local occupied: {[string]: Part} = {}
local ledger = require(script.Parent:WaitForChild("BuildLedger")).new(Config.MaxPieces)
local last: {[Player]: number} = {}
local shareLast: {[Player]: number} = {}
share.OnServerEvent:Connect(function(player: Player, guestId: any, allowed: any, requestId: any)
    if typeof(guestId) ~= "number" or guestId ~= guestId or guestId % 1 ~= 0 or math.abs(guestId) > 9007199254740991 or typeof(allowed) ~= "boolean" then return end
    if typeof(requestId) ~= "number" or requestId < 1 or requestId > 9007199254740991 or requestId % 1 ~= 0 then return end
    local now = os.clock()
    if shareLast[player] and now - shareLast[player] < 0.25 then return end
    shareLast[player] = now
    local guest = Players:GetPlayerByUserId(guestId)
    if not guest or guest == player then
        shareResult:FireClient(player, guestId, allowed, false, requestId)
        return
    end
    if ledger.setCollaborator(player.UserId, guestId, allowed) then
        shareResult:FireClient(player, guestId, allowed, true, requestId)
        shareNotice:FireClient(guest, player.Name, allowed)
    end
end)
local function key(p: Vector3): string
    return string.format("%d:%d:%d", p.X, p.Y, p.Z)
end
request.OnServerEvent:Connect(function(player: Player, action: any, position: any, color: any)
    local now = os.clock()
    if last[player] and now - last[player] < Config.MinInterval then return end
    last[player] = now
    if action ~= "place" and action ~= "remove" and action ~= "recolor" then return end
    if typeof(position) ~= "Vector3" then return end
    local entry = {x=position.X,y=position.Y,z=position.Z,color=if action == "remove" then "Sky" else color}
    if not Codec.encode({entry}) then return end
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not root or not root:IsA("BasePart") or not humanoid or humanoid.Health <= 0 then return end
    if (root.Position-position).Magnitude > Config.MaxDistance then return end
    local id = key(position)
    local existing = occupied[id]
    if action == "recolor" then
        if not existing or not ledger.canRecolor(player.UserId, id) then return end
        existing.Color = colors[color]
    elseif action == "remove" then
        local ownerId = ledger.ownerOf(id)
        if not existing or not ledger.remove(player.UserId, id) then return end
        if ownerId and ownerId ~= player.UserId then
            local owner = Players:GetPlayerByUserId(ownerId)
            if owner then result:FireClient(owner, action, ledger.count(ownerId), Config.MaxPieces) end
        end
        occupied[id] = nil
        existing:Destroy()
    else
        if existing or not ledger.canPlace(player.UserId, id) then return end
        local overlap = OverlapParams.new()
        overlap.RespectCanCollide = true
        if #workspace:GetPartBoundsInBox(CFrame.new(position), Vector3.one*(Config.Grid-0.1), overlap) > 0 then return end
        local part = Instance.new("Part")
        part.Name = "CreativeBlock"; part.Anchored = true
        part.Size = Vector3.one*Config.Grid; part.Position = position
        part.Color = colors[color]; part:SetAttribute("OwnerUserId",player.UserId)
        if not ledger.place(player.UserId, id) then part:Destroy(); return end
        part.Parent = builds; occupied[id] = part
    end
    result:FireClient(player, action, ledger.count(player.UserId), Config.MaxPieces)
end)
Players.PlayerRemoving:Connect(function(player)
    for _, id in ipairs(ledger.clear(player.UserId)) do
        local part = occupied[id]
        occupied[id] = nil
        if part then part:Destroy() end
    end
    last[player] = nil
    shareLast[player] = nil
end)
