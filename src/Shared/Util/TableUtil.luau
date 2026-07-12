local TableUtil = {}

function TableUtil.shallowCopy<T>(t: { T }): { T }
	local copy = {}
	for i, v in t do
		copy[i] = v
	end
	return copy
end

function TableUtil.deepCopy(t: any): any
	if type(t) ~= "table" then
		return t
	end
	local copy = {}
	for k, v in t do
		copy[k] = TableUtil.deepCopy(v)
	end
	return copy
end

function TableUtil.pickRandom<T>(t: { T }, count: number): { T }
	local pool = TableUtil.shallowCopy(t)
	local result = {}
	count = math.min(count, #pool)
	for _ = 1, count do
		local idx = math.random(1, #pool)
		table.insert(result, pool[idx])
		table.remove(pool, idx)
	end
	return result
end

function TableUtil.findByProperty<T>(t: { T }, key: string, value: any): T?
	for _, item in t do
		if type(item) == "table" and (item :: any)[key] == value then
			return item
		end
	end
	return nil
end

function TableUtil.mergeUnique(existing: { string }, additions: { string }): { string }
	local seen = {}
	local result = {}
	for _, v in existing do
		if not seen[v] then
			seen[v] = true
			table.insert(result, v)
		end
	end
	for _, v in additions do
		if not seen[v] then
			seen[v] = true
			table.insert(result, v)
		end
	end
	return result
end

return TableUtil
