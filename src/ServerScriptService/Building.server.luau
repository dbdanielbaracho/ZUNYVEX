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
-- Shared physical transaction path for ordinary placement and future authorized copies.
local Copy = require(script.Parent:WaitForChild("CreationCopy"))
local Retention = require(script.Parent:WaitForChild("CopyRecoveryRetention"))
local recovery = Retention.new(64, 5, 1)
local observed: {[number]: () -> boolean} = {}
-- A held removal is retried only when its exact part changes ancestry.
local function watchRemoval(ticket: number, part: Part)
    local previous = part.Parent
    observed[ticket] = function()
        local current = part.Parent
        if current == previous then return false end
        previous = current
        return true
    end
end
local physicalSnapshots: {[Part]: any} = setmetatable({}, {__mode = "k"})
local adapter = require(script.Parent:WaitForChild("CreationPhysicalAdapter")).new({
    physicalState = function(piece: Part, id: string)
        -- Compare exact parent and index identity, not unrelated workspace activity.
        -- Preserve exact parent identity, including moves between non-build folders.
        local parent = piece.Parent
        local indexed = occupied[id] == piece
        local snapshot = physicalSnapshots[piece]
        if not snapshot or snapshot.parent ~= parent or snapshot.indexed ~= indexed then
            snapshot = {parent = parent, indexed = indexed}
            physicalSnapshots[piece] = snapshot
        end
        return snapshot
    end,
    lookup = function(id: string) return occupied[id] end,
    isClear = function(entry: any)
        local overlap = OverlapParams.new()
        overlap.RespectCanCollide = true
        return #workspace:GetPartBoundsInBox(CFrame.new(entry.x, entry.y, entry.z), Vector3.one*(Config.Grid-0.1), overlap) == 0
    end,
    allocate = function(entry: any, owner: number)
        local part = Instance.new("Part")
        part.Name = "CreativeBlock"; part.Anchored = true
        part.Size = Vector3.one*Config.Grid
        part.Position = Vector3.new(entry.x, entry.y, entry.z)
        part.Color = colors[entry.color]
        part:SetAttribute("OwnerUserId", owner)
        return part
    end,
    attach = function(part: Part, id: string)
        part.Parent = builds
        occupied[id] = part
    end,
    destroy = function(part: Part)
        part:Destroy()
        return true
    end,
    unindex = function(id: string, part: Part)
        if occupied[id] == part then occupied[id] = nil end
    end,
})
local function placeEntries(owner: number, entries: {any}): boolean
    if not Codec.encode(entries) then return false end
    local ticket = recovery.reserve()
    if not ticket then return false end
    local ok, _, reconcile, changed = Copy.execute(ledger, owner, entries, adapter)
    if reconcile then
        if changed then observed[ticket] = changed end
        assert(recovery.retain(ticket, reconcile, os.clock()))
    else
        assert(recovery.complete(ticket))
    end
    return ok
end
task.spawn(function()
    while true do
        task.wait(1)
        local now = os.clock()
        recovery.step(now, 8)
        for ticket, changed in pairs(observed) do
            local state = recovery.state(ticket)
            if state == nil then observed[ticket] = nil
            elseif state == "held" then
                -- A faulty observer must not terminate the recovery worker or release a reservation.
                local ok, dirty = pcall(changed)
                if ok and dirty then recovery.retry(ticket, now) end
            end
        end
    end
end)
-- Reserve recovery capacity before quarantining a live cell.
local function removeCell(actor: number, id: string): boolean
    local owner = ledger.ownerOf(id)
    local part = occupied[id]
    if not owner or not part or not ledger.canEdit(owner, actor) then return false end
    local ticket = recovery.reserve()
    if not ticket then return false end
    local token = ledger.quarantine(owner, id)
    if not token then recovery.complete(ticket); return false end
    local destroyed = false
    local function reconcile(): (boolean, {string})
        if not destroyed then
            local ok = pcall(function() part:Destroy() end)
            if not ok then return false, {"destroy:" .. id} end
            destroyed = true
        end
        if occupied[id] == part then occupied[id] = nil end
        if not ledger.releaseQuarantine(owner, id, token) then return false, {"release:" .. id} end
        return true, {}
    end
    local done = reconcile()
    if done then
        recovery.complete(ticket)
    else
        watchRemoval(ticket, part)
        assert(recovery.retain(ticket, reconcile, os.clock()))
    end
    return done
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
        if not existing or not removeCell(player.UserId, id) then return end
        if ownerId and ownerId ~= player.UserId then
            local owner = Players:GetPlayerByUserId(ownerId)
            if owner then result:FireClient(owner, action, ledger.count(ownerId), Config.MaxPieces) end
        end
    else
        if not placeEntries(player.UserId, {entry}) then return end
    end
    result:FireClient(player, action, ledger.count(player.UserId), Config.MaxPieces)
end)
-- Retain departed owners until all non-quarantined cells have been admitted.
-- Retry only when recovery capacity is available; never release a live reservation.
local departed: {[number]: boolean} = {}
local lastDepartedOwner = -math.huge
local function drainDeparted(owner: number, budget: number)
    local ids = ledger.ownedCells(owner)
    for i = 1, math.min(budget, #ids) do
        if recovery.count() >= 64 then break end
        removeCell(owner, ids[i])
    end
    if #ledger.ownedCells(owner) == 0 then departed[owner] = nil end
end
task.spawn(function()
    while true do
        task.wait(1)
        if recovery.count() < 64 then
            local budget = 8
            local owners = {}
            for owner in pairs(departed) do table.insert(owners, owner) end
            table.sort(owners)
            -- Start after the last attempted owner, wrapping around.
            local start = 1
            for i, owner in ipairs(owners) do
                if owner > lastDepartedOwner then start = i; break end
            end
            for offset = 0, #owners - 1 do
                if budget <= 0 or recovery.count() >= 64 then break end
                local owner = owners[(start + offset - 1) % #owners + 1]
                lastDepartedOwner = owner
                drainDeparted(owner, 1)
                budget -= 1
            end
        end
    end
end)
Players.PlayerAdded:Connect(function(player)
    -- Rejoining cancels pending session cleanup, not already quarantined recovery.
    departed[player.UserId] = nil
end)
Players.PlayerRemoving:Connect(function(player)
    departed[player.UserId] = true
    drainDeparted(player.UserId, 8)
    -- Revoke grants without releasing any surviving physical reservations.
    ledger.revokeGrants(player.UserId)
    last[player] = nil
    shareLast[player] = nil
end)
