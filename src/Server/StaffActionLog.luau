local StaffActionLog = {
	_entries = {} :: { { timestamp: number, actor: string, action: string, target: string?, detail: string? } },
	_maxEntries = 200,
}

function StaffActionLog.log(actor: string, action: string, target: string?, detail: string?)
	table.insert(StaffActionLog._entries, {
		timestamp = os.time(),
		actor = actor,
		action = action,
		target = target,
		detail = detail,
	})
	while #StaffActionLog._entries > StaffActionLog._maxEntries do
		table.remove(StaffActionLog._entries, 1)
	end
end

function StaffActionLog.getAll(): { any }
	return StaffActionLog._entries
end

function StaffActionLog.getModerationEntries(): { any }
	local result = {}
	local modActions = {
		Kick = true,
		TempBan = true,
		Ban = true,
		Warn = true,
		Mute = true,
		Unmute = true,
		Freeze = true,
		Unfreeze = true,
		Announce = true,
		PM = true,
	}
	for _, entry in StaffActionLog._entries do
		if modActions[entry.action] then
			table.insert(result, entry)
		end
	end
	return result
end

return StaffActionLog
