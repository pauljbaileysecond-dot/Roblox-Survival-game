local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RemoteNames = require(script.Parent.RemoteNames)

local Remotes = {}

function Remotes.setup(): Folder
	local folder = ReplicatedStorage:FindFirstChild("Remotes")
	if not folder then
		folder = Instance.new("Folder")
		folder.Name = "Remotes"
		folder.Parent = ReplicatedStorage
	end

	for _, name in RemoteNames do
		if not folder:FindFirstChild(name) then
			local isServerToClient = name:find("Status")
				or name:find("Log")
				or name:find("Changed")
				or name:find("Assigned")
				or name:find("Update")
				or name:find("Announce")
				or name:find("Warn")
				or name:find("Eliminated")
				or name:find("Escape")
				or name:find("PM")

			local remote
			if isServerToClient and not name:find("Request") and not name:find("Vote") and not name:find("Purchase") and not name:find("Equip") and not name:find("Command") and not name:find("Promote") and not name:find("Demote") and not name:find("Open") and not name:find("Attack") and not name:find("Sprint") then
				remote = Instance.new("RemoteEvent")
			elseif name == "OpenDoor" then
				remote = Instance.new("RemoteEvent")
			else
				remote = Instance.new("RemoteEvent")
			end
			remote.Name = name
			remote.Parent = folder
		end
	end

	return folder
end

function Remotes.get(name: string): RemoteEvent
	local folder = ReplicatedStorage:WaitForChild("Remotes")
	return folder:WaitForChild(name) :: RemoteEvent
end

return Remotes
