local Players = game:GetService("Players")

local AdminPermissions = require(game.ReplicatedStorage.Shared.Config.AdminPermissions)
local AdminStore = require(script.Parent.Data.AdminStore)
local StaffActionLog = require(script.Parent.StaffActionLog)
local Remotes = require(game.ReplicatedStorage.Shared.Remotes)

local AdminService = {
	_muted = {} :: { [number]: boolean },
	_frozen = {} :: { [number]: boolean },
	_warns = {} :: { [number]: number },
	_joinTimes = {} :: { [number]: number },
}

function AdminService.isAdmin(player: Player): boolean
	return AdminStore.isAdmin(player.UserId)
end

function AdminService.onPlayerAdded(player: Player)
	AdminService._joinTimes[player.UserId] = os.time()

	if AdminService.isAdmin(player) then
		task.defer(function()
			Remotes.get("AdminStatus"):FireClient(player, true)
		end)
	end
end

function AdminService.onPlayerRemoving(player: Player)
	AdminService._muted[player.UserId] = nil
	AdminService._frozen[player.UserId] = nil
	AdminService._warns[player.UserId] = nil
	AdminService._joinTimes[player.UserId] = nil
end

function AdminService.applyAdminVisuals(player: Player, character: Model)
	if not AdminService.isAdmin(player) then
		return
	end

	local head = character:FindFirstChild("Head")
	if head then
		local billboard = Instance.new("BillboardGui")
		billboard.Name = "AdminTag"
		billboard.Size = UDim2.fromOffset(100, 24)
		billboard.StudsOffset = Vector3.new(0, 2.5, 0)
		billboard.AlwaysOnTop = true
		billboard.Parent = head

		local label = Instance.new("TextLabel")
		label.Size = UDim2.fromScale(1, 1)
		label.BackgroundTransparency = 1
		label.Text = "[ADMIN]"
		label.TextColor3 = Color3.fromRGB(160, 190, 220)
		label.Font = Enum.Font.GothamBold
		label.TextScaled = true
		label.Parent = billboard
	end
end

function AdminService.isMuted(userId: number): boolean
	return AdminService._muted[userId] == true
end

function AdminService.setMuted(userId: number, muted: boolean)
	AdminService._muted[userId] = if muted then true else nil
end

function AdminService.isFrozen(userId: number): boolean
	return AdminService._frozen[userId] == true
end

function AdminService.setFrozen(player: Player, frozen: boolean)
	AdminService._frozen[player.UserId] = if frozen then true else nil
	local char = player.Character
	if char then
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.Anchored = frozen
		end
	end
end

function AdminService.addWarn(userId: number): number
	AdminService._warns[userId] = (AdminService._warns[userId] or 0) + 1
	return AdminService._warns[userId]
end

function AdminService.getWarnCount(userId: number): number
	return AdminService._warns[userId] or 0
end

function AdminService.getJoinTime(userId: number): number?
	return AdminService._joinTimes[userId]
end

function AdminService.canPerform(action: string): boolean
	for _, allowed in AdminPermissions.AllowedActions do
		if allowed == action then
			return true
		end
	end
	return false
end

function AdminService.promote(target: Player, promotedBy: Player)
	AdminStore.addAdmin(target.UserId, target.Name, promotedBy.Name)
	StaffActionLog.log(promotedBy.Name, "PromoteAdmin", target.Name)
	Remotes.get("AdminStatus"):FireClient(target, true)
end

function AdminService.demote(target: Player, demotedBy: Player)
	AdminStore.removeAdmin(target.UserId)
	StaffActionLog.log(demotedBy.Name, "DemoteAdmin", target.Name)
	Remotes.get("AdminStatus"):FireClient(target, false)
end

return AdminService
