return {
	AllowedActions = {
		"Kick",
		"TempBan",
		"Warn",
		"Mute",
		"Unmute",
		"Freeze",
		"Unfreeze",
		"Spectate",
		"TeleportTo",
		"BringHere",
		"Announce",
		"PM",
		"EndRoundEarly",
		"SkipIntermission",
		"ViewLog",
		"PlayerLookup",
	},

	TempBanDurations = {
		["1h"] = 3600,
		["1d"] = 86400,
		["7d"] = 604800,
	},

	MaxWarnsBeforeKick = 3,
	AnnounceCharLimit = 200,
	BringCooldown = 5,
}
