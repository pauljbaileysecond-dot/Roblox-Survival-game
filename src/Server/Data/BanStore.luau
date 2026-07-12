local DataStoreService = game:GetService("DataStoreService")

local BanStore = {
	StoreName = "BanList_v1",
	TempBanStoreName = "TempBanList_v1",
}

function BanStore.getPermanentStore()
	return DataStoreService:GetDataStore(BanStore.StoreName)
end

function BanStore.getTempStore()
	return DataStoreService:GetDataStore(BanStore.TempBanStoreName)
end

function BanStore.isBanned(userId: number): (boolean, string?)
	local uid = tostring(userId)

	local ok, perm = pcall(function()
		return BanStore.getPermanentStore():GetAsync(uid)
	end)
	if ok and perm then
		return true, perm.reason or "You are permanently banned."
	end

	local ok2, temp = pcall(function()
		return BanStore.getTempStore():GetAsync(uid)
	end)
	if ok2 and temp and temp.expiresAt and temp.expiresAt > os.time() then
		return true, temp.reason or "You are temporarily banned."
	end

	return false, nil
end

function BanStore.permanentBan(userId: number, reason: string, bannedBy: string)
	pcall(function()
		BanStore.getPermanentStore():SetAsync(tostring(userId), {
			reason = reason,
			bannedBy = bannedBy,
			bannedAt = os.time(),
		})
	end)
end

function BanStore.tempBan(userId: number, durationSeconds: number, reason: string, bannedBy: string)
	pcall(function()
		BanStore.getTempStore():SetAsync(tostring(userId), {
			reason = reason,
			bannedBy = bannedBy,
			bannedAt = os.time(),
			expiresAt = os.time() + durationSeconds,
		})
	end)
end

return BanStore
