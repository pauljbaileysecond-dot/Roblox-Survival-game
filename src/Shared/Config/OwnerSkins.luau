return {
	GrantedSkins = {
		"Owner_Piggy",
		"Owner_Bunny",
		"Owner_Zompiggy",
		"Owner_Foxy",
	},

	Effects = {
		crown = true,
		nameTag = "[OWNER]",
		chatPrefix = "👑",
	},

	SkinDefinitions = {
		Owner_Piggy = {
			displayName = "Owner Piggy",
			role = "Killer",
			bodyColor = Color3.fromRGB(255, 120, 140),
			glowColor = Color3.fromRGB(255, 0, 60),
			effect = "redGlow",
		},
		Owner_Bunny = {
			displayName = "Owner Bunny",
			role = "Survivor",
			bodyColor = Color3.fromRGB(200, 200, 220),
			glowColor = Color3.fromRGB(0, 229, 255),
			effect = "cyanTrail",
		},
		Owner_Zompiggy = {
			displayName = "Owner Zompiggy",
			role = "Killer",
			bodyColor = Color3.fromRGB(80, 160, 80),
			glowColor = Color3.fromRGB(0, 255, 80),
			effect = "greenFog",
		},
		Owner_Foxy = {
			displayName = "Owner Foxy",
			role = "Killer",
			bodyColor = Color3.fromRGB(255, 140, 40),
			glowColor = Color3.fromRGB(255, 80, 0),
			effect = "orangeFlame",
		},
	},
}
