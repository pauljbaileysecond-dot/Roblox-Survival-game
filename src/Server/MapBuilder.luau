local CollectionService = game:GetService("CollectionService")
local Workspace = game:GetService("Workspace")

local KeyColors = require(game.ReplicatedStorage.Shared.Config.KeyColors)

local MapBuilder = {}

local function createPart(props: { [string]: any }): Part
	local part = Instance.new("Part")
	for k, v in props do
		(part :: any)[k] = v
	end
	part.Anchored = true
	return part
end

local function addSpawn(parent: Instance, name: string, position: Vector3, color: Color3)
	local spawn = createPart({
		Name = name,
		Size = Vector3.new(4, 1, 4),
		Position = position,
		Color = color,
		Material = Enum.Material.Neon,
		Transparency = 0.5,
		CanCollide = false,
		Parent = parent,
	})
	CollectionService:AddTag(spawn, name)
	return spawn
end

local function addKeySpawn(parent: Instance, keyColor: string, position: Vector3)
	local color = KeyColors[keyColor] or Color3.new(1, 1, 1)
	local key = createPart({
		Name = "Key_" .. keyColor,
		Size = Vector3.new(1.5, 0.5, 2),
		Position = position,
		Color = color,
		Material = Enum.Material.Neon,
		CanCollide = false,
		Parent = parent,
	})
	key:SetAttribute("KeyColor", keyColor)
	CollectionService:AddTag(key, "KeySpawn")

	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = "Pick up " .. keyColor .. " Key"
	prompt.ObjectText = keyColor .. " Key"
	prompt.HoldDuration = 0
	prompt.MaxActivationDistance = 8
	prompt.Parent = key
	return key
end

local function addDoor(parent: Instance, keyColor: string, position: Vector3, size: Vector3)
	local door = createPart({
		Name = "Door_" .. keyColor,
		Size = size,
		Position = position,
		Color = Color3.fromRGB(60, 40, 30),
		Material = Enum.Material.Wood,
		Parent = parent,
	})
	door:SetAttribute("RequiredKey", keyColor)
	door:SetAttribute("IsOpen", false)
	CollectionService:AddTag(door, "Door")

	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = "Unlock"
	prompt.ObjectText = keyColor .. " Door"
	prompt.HoldDuration = 0.5
	prompt.MaxActivationDistance = 8
	prompt.Parent = door
	return door
end

local function addEscapeZone(parent: Instance, position: Vector3)
	local zone = createPart({
		Name = "EscapeZone",
		Size = Vector3.new(8, 6, 3),
		Position = position,
		Color = Color3.fromRGB(50, 255, 100),
		Material = Enum.Material.Neon,
		Transparency = 0.6,
		CanCollide = false,
		Parent = parent,
	})
	CollectionService:AddTag(zone, "EscapeZone")
	return zone
end

function MapBuilder.buildAlleyDistrict(): Model
	local map = Instance.new("Model")
	map.Name = "AlleyDistrict"

	-- Floor
	createPart({
		Name = "Floor",
		Size = Vector3.new(120, 1, 80),
		Position = Vector3.new(0, 0, 0),
		Color = Color3.fromRGB(35, 35, 40),
		Material = Enum.Material.Concrete,
		Parent = map,
	})

	-- Walls
	createPart({
		Name = "WallLeft",
		Size = Vector3.new(2, 12, 80),
		Position = Vector3.new(-30, 6, 0),
		Color = Color3.fromRGB(45, 45, 50),
		Parent = map,
	})
	createPart({
		Name = "WallRight",
		Size = Vector3.new(2, 12, 80),
		Position = Vector3.new(30, 6, 0),
		Color = Color3.fromRGB(45, 45, 50),
		Parent = map,
	})
	createPart({
		Name = "WallBack",
		Size = Vector3.new(62, 12, 2),
		Position = Vector3.new(0, 6, -40),
		Color = Color3.fromRGB(45, 45, 50),
		Parent = map,
	})

	addSpawn(map, "SurvivorSpawn", Vector3.new(0, 1, 30), Color3.fromRGB(50, 150, 255))
	addSpawn(map, "SurvivorSpawn", Vector3.new(-10, 1, 30), Color3.fromRGB(50, 150, 255))
	addSpawn(map, "SurvivorSpawn", Vector3.new(10, 1, 30), Color3.fromRGB(50, 150, 255))
	addSpawn(map, "KillerSpawn", Vector3.new(0, 1, -30), Color3.fromRGB(255, 50, 50))

	addKeySpawn(map, "Red", Vector3.new(-20, 2, 10))
	addKeySpawn(map, "Blue", Vector3.new(20, 2, 10))

	addDoor(map, "Red", Vector3.new(-15, 4, 0), Vector3.new(2, 8, 10))
	addDoor(map, "Blue", Vector3.new(15, 4, -15), Vector3.new(2, 8, 10))

	addEscapeZone(map, Vector3.new(0, 4, -38))

	map.PrimaryPart = map:FindFirstChild("Floor")
	return map
end

function MapBuilder.buildSubwayRuins(): Model
	local map = Instance.new("Model")
	map.Name = "SubwayRuins"

	createPart({
		Name = "Floor",
		Size = Vector3.new(150, 1, 100),
		Position = Vector3.new(0, 0, 0),
		Color = Color3.fromRGB(30, 30, 35),
		Material = Enum.Material.Slate,
		Parent = map,
	})

	-- Upper platform
	createPart({
		Name = "UpperPlatform",
		Size = Vector3.new(60, 1, 30),
		Position = Vector3.new(-30, 8, 0),
		Color = Color3.fromRGB(40, 40, 45),
		Material = Enum.Material.Concrete,
		Parent = map,
	})

	-- Stairs representation
	createPart({
		Name = "Stairs",
		Size = Vector3.new(6, 8, 10),
		Position = Vector3.new(-5, 4, 0),
		Color = Color3.fromRGB(50, 50, 55),
		Parent = map,
	})

	addSpawn(map, "SurvivorSpawn", Vector3.new(20, 1, 40), Color3.fromRGB(50, 150, 255))
	addSpawn(map, "SurvivorSpawn", Vector3.new(30, 1, 40), Color3.fromRGB(50, 150, 255))
	addSpawn(map, "SurvivorSpawn", Vector3.new(-30, 9, 0), Color3.fromRGB(50, 150, 255))
	addSpawn(map, "KillerSpawn", Vector3.new(0, 1, -40), Color3.fromRGB(255, 50, 50))

	addKeySpawn(map, "Red", Vector3.new(25, 2, 20))
	addKeySpawn(map, "Blue", Vector3.new(-25, 9, -5))
	addKeySpawn(map, "Green", Vector3.new(0, 2, -10))

	addDoor(map, "Red", Vector3.new(10, 4, 15), Vector3.new(2, 8, 8))
	addDoor(map, "Blue", Vector3.new(-20, 10, 10), Vector3.new(8, 6, 2))
	addDoor(map, "Green", Vector3.new(0, 4, -25), Vector3.new(10, 8, 2))

	addEscapeZone(map, Vector3.new(40, 4, -45))

	map.PrimaryPart = map:FindFirstChild("Floor")
	return map
end

function MapBuilder.buildAllTemplates()
	local templates = Workspace:FindFirstChild("MapTemplates")
	if not templates then
		templates = Instance.new("Folder")
		templates.Name = "MapTemplates"
		templates.Parent = Workspace
	end
	templates:ClearAllChildren()

	local alley = MapBuilder.buildAlleyDistrict()
	alley.Parent = templates

	local subway = MapBuilder.buildSubwayRuins()
	subway.Parent = templates

	return templates
end

return MapBuilder
