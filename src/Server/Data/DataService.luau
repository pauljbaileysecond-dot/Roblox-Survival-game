local Players = game:GetService("Players")

local TableUtil = require(game.ReplicatedStorage.Shared.Util.TableUtil)
local PlayerDataTemplate = require(script.Parent.PlayerData)

local DataService = {
	_profiles = {} :: { [Player]: any },
	_loading = {} :: { [Player]: boolean },
}

function DataService.getProfile(player: Player): any?
	return DataService._profiles[player]
end

function DataService.loadPlayer(player: Player): any?
	if DataService._profiles[player] then
		return DataService._profiles[player]
	end
	if DataService._loading[player] then
		repeat
			task.wait()
		until DataService._profiles[player] or not DataService._loading[player]
		return DataService._profiles[player]
	end

	DataService._loading[player] = true
	local data = PlayerDataTemplate.getDefault()

	local ok, result = pcall(function()
		return PlayerDataTemplate.getStore():GetAsync(tostring(player.UserId))
	end)

	if ok and type(result) == "table" then
		for key, value in result do
			data[key] = value
		end
		if type(data.stats) ~= "table" then
			data.stats = PlayerDataTemplate.getDefault().stats
		end
		if type(data.ownedSkins) ~= "table" then
			data.ownedSkins = PlayerDataTemplate.getDefault().ownedSkins
		end
	end

	DataService._profiles[player] = data
	DataService._loading[player] = nil
	return data
end

function DataService.savePlayer(player: Player)
	local data = DataService._profiles[player]
	if not data then
		return
	end
	pcall(function()
		PlayerDataTemplate.getStore():SetAsync(tostring(player.UserId), data)
	end)
end

function DataService.releasePlayer(player: Player)
	DataService.savePlayer(player)
	DataService._profiles[player] = nil
end

function DataService.addCoins(player: Player, amount: number)
	local data = DataService.getProfile(player)
	if not data then
		return
	end
	data.coins = math.max(0, data.coins + amount)
	return data.coins
end

function DataService.setCoins(player: Player, amount: number)
	local data = DataService.getProfile(player)
	if not data then
		return
	end
	data.coins = math.max(0, amount)
	return data.coins
end

function DataService.grantSkins(player: Player, skinIds: { string })
	local data = DataService.getProfile(player)
	if not data then
		return
	end
	data.ownedSkins = TableUtil.mergeUnique(data.ownedSkins, skinIds)
end

function DataService.ownsSkin(player: Player, skinId: string): boolean
	local data = DataService.getProfile(player)
	if not data then
		return false
	end
	for _, id in data.ownedSkins do
		if id == skinId then
			return true
		end
	end
	return false
end

function DataService.purchaseSkin(player: Player, skinId: string, price: number): (boolean, string?)
	local data = DataService.getProfile(player)
	if not data then
		return false, "Profile not loaded"
	end
	if DataService.ownsSkin(player, skinId) then
		return false, "Already owned"
	end
	if data.coins < price then
		return false, "Not enough coins"
	end
	data.coins -= price
	table.insert(data.ownedSkins, skinId)
	return true, nil
end

function DataService.equipSkin(player: Player, skinId: string, role: string): (boolean, string?)
	local data = DataService.getProfile(player)
	if not data then
		return false, "Profile not loaded"
	end
	if not DataService.ownsSkin(player, skinId) then
		return false, "Skin not owned"
	end
	if role == "Survivor" then
		data.equippedSurvivorSkin = skinId
	elseif role == "Killer" then
		data.equippedKillerSkin = skinId
	end
	return true, nil
end

Players.PlayerRemoving:Connect(function(player)
	DataService.releasePlayer(player)
end)

return DataService
