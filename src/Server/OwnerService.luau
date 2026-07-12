local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")

local OwnersConfig = require(game.ReplicatedStorage.Shared.Config.Owners)
local OwnerSkinsConfig = require(game.ReplicatedStorage.Shared.Config.OwnerSkins)
local AdminStore = require(script.Parent.Data.AdminStore)
local DataService = require(script.Parent.Data.DataService)
local StaffActionLog = require(script.Parent.StaffActionLog)
local Remotes = require(game.ReplicatedStorage.Shared.Remotes)

local OwnerService = {}

function OwnerService.isOwner(player: Player): boolean
	if OwnersConfig.AllowGameCreator and game.CreatorId == player.UserId then
		return true
	end
	for _, name in OwnersConfig.Usernames do
		if player.Name == name then
			return true
		end
	end
	return false
end

function OwnerService.onPlayerAdded(player: Player)
	if not OwnerService.isOwner(player) then
		return
	end

	DataService.grantSkins(player, OwnerSkinsConfig.GrantedSkins)
	StaffActionLog.log(player.Name, "OwnerJoin", nil, "Owner perks granted")

	task.defer(function()
		local statusRemote = Remotes.get("OwnerStatus")
		statusRemote:FireClient(player, true)
	end)
end

function OwnerService.applyOwnerVisuals(player: Player, character: Model)
	if not OwnerService.isOwner(player) then
		return
	end

	local head = character:FindFirstChild("Head")
	if head then
		local billboard = Instance.new("BillboardGui")
		billboard.Name = "OwnerTag"
		billboard.Size = UDim2.fromOffset(120, 30)
		billboard.StudsOffset = Vector3.new(0, 3, 0)
		billboard.AlwaysOnTop = true
		billboard.Parent = head

		local label = Instance.new("TextLabel")
		label.Size = UDim2.fromScale(1, 1)
		label.BackgroundTransparency = 1
		label.Text = OwnerSkinsConfig.Effects.nameTag
		label.TextColor3 = Color3.fromRGB(255, 200, 50)
		label.Font = Enum.Font.GothamBold
		label.TextScaled = true
		label.Parent = billboard
	end

	if OwnerSkinsConfig.Effects.crown then
		local crown = Instance.new("Part")
		crown.Name = "OwnerCrown"
		crown.Size = Vector3.new(1.2, 0.4, 1.2)
		crown.Color = Color3.fromRGB(255, 200, 50)
		crown.Material = Enum.Material.Neon
		crown.CanCollide = false
		crown.Anchored = false
		crown.Parent = character

		local head = character:FindFirstChild("Head")
		if head then
			local weld = Instance.new("Weld")
			weld.Part0 = head
			weld.Part1 = crown
			weld.C0 = CFrame.new(0, 0.8, 0)
			weld.Parent = crown
		end
	end
end

function OwnerService.setupChatPrefix(player: Player)
	if not OwnerService.isOwner(player) then
		return
	end
	player.Chatted:Connect(function(message)
		-- Prefix handled visually via name tag; chat prefix available for future filter hook
	end)
end

return OwnerService
