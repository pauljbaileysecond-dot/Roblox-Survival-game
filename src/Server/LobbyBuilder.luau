local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local LobbyBuilder = {}

local function createPart(props: { [string]: any }): Part
	local part = Instance.new("Part")
	for k, v in props do
		(part :: any)[k] = v
	end
	part.Anchored = true
	return part
end

function LobbyBuilder.build()
	local lobby = Workspace:FindFirstChild("Lobby")
	if not lobby then
		lobby = Instance.new("Folder")
		lobby.Name = "Lobby"
		lobby.Parent = Workspace
	end
	lobby:ClearAllChildren()

	-- Ground - cracked asphalt alley
	local ground = createPart({
		Name = "Ground",
		Size = Vector3.new(200, 1, 200),
		Position = Vector3.new(0, -0.5, 0),
		Color = Color3.fromRGB(25, 25, 30),
		Material = Enum.Material.Asphalt,
		Parent = lobby,
	})

	-- Spawn platform
	local spawn = Instance.new("SpawnLocation")
	spawn.Name = "LobbySpawn"
	spawn.Size = Vector3.new(12, 1, 12)
	spawn.Position = Vector3.new(0, 0.5, 0)
	spawn.Color = Color3.fromRGB(40, 40, 55)
	spawn.Material = Enum.Material.Concrete
	spawn.Anchored = true
	spawn.Neutral = true
	spawn.Parent = lobby

	-- City skyline background buildings
	for i = 1, 12 do
		local height = math.random(40, 100)
		local width = math.random(15, 30)
		local depth = math.random(15, 25)
		local x = -150 + (i - 1) * 28 + math.random(-5, 5)
		local building = createPart({
			Name = "Building_" .. i,
			Size = Vector3.new(width, height, depth),
			Position = Vector3.new(x, height / 2, -120),
			Color = Color3.fromRGB(math.random(15, 30), math.random(15, 25), math.random(20, 35)),
			Material = Enum.Material.Concrete,
			Parent = lobby,
		})

		-- Broken windows (neon accents)
		for w = 1, math.random(2, 5) do
			local window = createPart({
				Name = "Window",
				Size = Vector3.new(2, 2, 0.2),
				Position = building.Position + Vector3.new(
					math.random(-width / 3, width / 3),
					math.random(-height / 4, height / 4),
					depth / 2 + 0.1
				),
				Color = if math.random() > 0.5
					then Color3.fromRGB(255, 45, 122)
					else Color3.fromRGB(0, 229, 255),
				Material = Enum.Material.Neon,
				Parent = building,
			})
		end
	end

	-- Streetlights
	for _, pos in { Vector3.new(-30, 0, -20), Vector3.new(30, 0, -20), Vector3.new(0, 0, 25) } do
		local pole = createPart({
			Name = "StreetlightPole",
			Size = Vector3.new(0.5, 12, 0.5),
			Position = pos + Vector3.new(0, 6, 0),
			Color = Color3.fromRGB(50, 50, 55),
			Material = Enum.Material.Metal,
			Parent = lobby,
		})
		local light = createPart({
			Name = "StreetlightLamp",
			Size = Vector3.new(2, 0.5, 1),
			Position = pos + Vector3.new(0, 12, 0),
			Color = Color3.fromRGB(255, 200, 100),
			Material = Enum.Material.Neon,
			Parent = lobby,
		})
		local pointLight = Instance.new("PointLight")
		pointLight.Color = Color3.fromRGB(255, 200, 120)
		pointLight.Brightness = 2
		pointLight.Range = 30
		pointLight.Parent = light
	end

	-- Neon signs
	local neonSign = createPart({
		Name = "NeonSign",
		Size = Vector3.new(20, 3, 0.5),
		Position = Vector3.new(0, 15, -40),
		Color = Color3.fromRGB(255, 45, 122),
		Material = Enum.Material.Neon,
		Parent = lobby,
	})
	local signLight = Instance.new("PointLight")
	signLight.Color = Color3.fromRGB(255, 45, 122)
	signLight.Brightness = 3
	signLight.Range = 40
	signLight.Parent = neonSign

	local neonSign2 = createPart({
		Name = "NeonSignCyan",
		Size = Vector3.new(15, 2, 0.5),
		Position = Vector3.new(-25, 10, -35),
		Color = Color3.fromRGB(0, 229, 255),
		Material = Enum.Material.Neon,
		Parent = lobby,
	})

	-- Fog particles
	local fogEmitter = Instance.new("Part")
	fogEmitter.Name = "FogEmitter"
	fogEmitter.Size = Vector3.new(1, 1, 1)
	fogEmitter.Transparency = 1
	fogEmitter.Anchored = true
	fogEmitter.CanCollide = false
	fogEmitter.Position = Vector3.new(0, 2, -30)
	fogEmitter.Parent = lobby

	local particles = Instance.new("ParticleEmitter")
	particles.Color = ColorSequence.new(Color3.fromRGB(180, 180, 200))
	particles.Size = NumberSequence.new(8, 15)
	particles.Lifetime = NumberRange.new(4, 8)
	particles.Rate = 5
	particles.Speed = NumberRange.new(1, 3)
	particles.SpreadAngle = Vector2.new(30, 30)
	particles.Transparency = NumberSequence.new(0.6, 1)
	particles.Parent = fogEmitter

	-- Puddles
	for _, puddlePos in { Vector3.new(-10, 0.05, 10), Vector3.new(15, 0.05, -5), Vector3.new(-5, 0.05, -15) } do
		createPart({
			Name = "Puddle",
			Size = Vector3.new(math.random(4, 8), 0.1, math.random(4, 8)),
			Position = puddlePos,
			Color = Color3.fromRGB(40, 50, 70),
			Material = Enum.Material.Glass,
			Transparency = 0.4,
			Parent = lobby,
		})
	end

	-- Camera anchor for cinematic view
	local cameraAnchor = Instance.new("Part")
	cameraAnchor.Name = "LobbyCameraAnchor"
	cameraAnchor.Size = Vector3.new(1, 1, 1)
	cameraAnchor.Transparency = 1
	cameraAnchor.Anchored = true
	cameraAnchor.CanCollide = false
	cameraAnchor.Position = Vector3.new(0, 8, 35)
	cameraAnchor.Parent = lobby

	-- Lighting setup
	Lighting.ClockTime = 0
	Lighting.Brightness = 1
	Lighting.Ambient = Color3.fromRGB(20, 20, 35)
	Lighting.OutdoorAmbient = Color3.fromRGB(30, 30, 50)
	Lighting.FogColor = Color3.fromRGB(15, 15, 25)
	Lighting.FogStart = 20
	Lighting.FogEnd = 200

	local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
	atmosphere.Density = 0.4
	atmosphere.Offset = 0.1
	atmosphere.Color = Color3.fromRGB(180, 180, 200)
	atmosphere.Decay = Color3.fromRGB(80, 80, 120)
	atmosphere.Glare = 0.1
	atmosphere.Haze = 1.5
	atmosphere.Parent = Lighting

	local bloom = Lighting:FindFirstChildOfClass("BloomEffect") or Instance.new("BloomEffect")
	bloom.Intensity = 0.8
	bloom.Size = 30
	bloom.Threshold = 1.2
	bloom.Parent = Lighting

	local cc = Lighting:FindFirstChildOfClass("ColorCorrectionEffect") or Instance.new("ColorCorrectionEffect")
	cc.Brightness = -0.05
	cc.Contrast = 0.15
	cc.Saturation = -0.2
	cc.TintColor = Color3.fromRGB(200, 190, 220)
	cc.Parent = Lighting

	return lobby
end

return LobbyBuilder
