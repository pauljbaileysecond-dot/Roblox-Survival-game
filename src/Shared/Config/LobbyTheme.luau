local LobbyTheme = {
	Colors = {
		Background = Color3.fromRGB(10, 10, 18),
		NeonPrimary = Color3.fromRGB(255, 45, 122),
		NeonSecondary = Color3.fromRGB(0, 229, 255),
		Text = Color3.fromRGB(232, 232, 240),
		TextMuted = Color3.fromRGB(140, 140, 160),
		Panel = Color3.fromRGB(18, 18, 30),
		PanelBorder = Color3.fromRGB(50, 50, 70),
		OwnerGold = Color3.fromRGB(255, 200, 50),
		AdminSilver = Color3.fromRGB(160, 190, 220),
		Success = Color3.fromRGB(80, 220, 120),
		Danger = Color3.fromRGB(255, 80, 80),
	},

	Fonts = {
		Title = Enum.Font.GothamBold,
		Body = Enum.Font.Gotham,
		Mono = Enum.Font.Code,
	},

	CornerRadius = UDim.new(0, 8),
	ButtonHeight = 40,
}

return LobbyTheme
