local DataStoreService = game:GetService("DataStoreService")

local AdminStore = {
	StoreName = "AdminList_v1",
	_cache = nil :: { [string]: any }?,
}

function AdminStore.getDatastore()
	return DataStoreService:GetDataStore(AdminStore.StoreName)
end

function AdminStore.load(): { [string]: any }
	if AdminStore._cache then
		return AdminStore._cache
	end
	local store = AdminStore.getDatastore()
	local ok, data = pcall(function()
		return store:GetAsync("AdminList")
	end)
	AdminStore._cache = if ok and type(data) == "table" then data else {}
	return AdminStore._cache
end

function AdminStore.save(list: { [string]: any })
	AdminStore._cache = list
	local store = AdminStore.getDatastore()
	pcall(function()
		store:SetAsync("AdminList", list)
	end)
end

function AdminStore.isAdmin(userId: number): boolean
	local list = AdminStore.load()
	return list[tostring(userId)] ~= nil
end

function AdminStore.addAdmin(userId: number, username: string, promotedBy: string)
	local list = AdminStore.load()
	list[tostring(userId)] = {
		username = username,
		promotedBy = promotedBy,
		promotedAt = os.time(),
	}
	AdminStore.save(list)
end

function AdminStore.removeAdmin(userId: number)
	local list = AdminStore.load()
	list[tostring(userId)] = nil
	AdminStore.save(list)
end

function AdminStore.getAll(): { [string]: any }
	return AdminStore.load()
end

return AdminStore
