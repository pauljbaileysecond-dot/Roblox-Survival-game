local GameConfig = {
	MinPlayersToStart = 2,
	MapVoteDuration = 30,
	IntermissionDuration = 15,
	ResultsDuration = 10,
	DefaultRoundTime = 360,

	CoinRewards = {
		Participation = 25,
		Escape = 50,
		Win = 100,
	},

	Sprint = {
		SpeedMultiplier = 1.6,
		MaxStamina = 100,
		DrainPerSecond = 20,
		RegenPerSecond = 15,
	},

	Killer = {
		WalkSpeed = 20,
		AttackCooldown = 1.2,
		AttackRange = 6,
		StunDuration = 2,
	},

	Survivor = {
		WalkSpeed = 16,
	},

	GodModeSpeed = 32,
	MaxCoinGrant = 100000,
}

return GameConfig
