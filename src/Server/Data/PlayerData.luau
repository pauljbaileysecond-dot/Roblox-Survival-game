local DataStoreService = game:GetService("DataStoreService")

local PlayerDataTemplate = {
	coins = 0,
	ownedSkins = { "DefaultSurvivor", "DefaultKiller" },
	equippedSurvivorSkin = "DefaultSurvivor",
	equippedKillerSkin = "DefaultKiller",
	stats = {
		wins = 0,
		escapes = 0,
		kills = 0,
	},
}

local PlayerData = {
	Template = PlayerDataTemplate,
	StoreName = "PlayerData_v1",
}

function PlayerData.getDefault()
	local copy = {}
	for k, v in PlayerDataTemplate do
		if type(v) == "table" then
			local sub = {}
			for sk, sv in v do
				sub[sk] = sv
			end
			copy[k] = sub
		else
			copy[k] = v
		end
	end
	return copy
end

function PlayerData.getStore()
	return DataStoreService:GetDataStore(PlayerData.StoreName)
end

return PlayerData
