-- Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Remote Events
local Events = {
	explodeSelf = ReplicatedStorage:WaitForChild("ExplodeSelfEvent"),
	explodeAll = ReplicatedStorage:WaitForChild("ExplodeAllEvent"),
	transformChicken = ReplicatedStorage:WaitForChild("TransformChickenEvent"),
	invertGravity = ReplicatedStorage:WaitForChild("InvertGravityEvent"),
	multiplyPlayers = ReplicatedStorage:WaitForChild("MultiplyPlayersEvent"),
	spawnMonster = ReplicatedStorage:WaitForChild("SpawnMonsterEvent"),
	chaosMode = ReplicatedStorage:WaitForChild("ChaosModeEvent")
}

-- Get the part and its click detector
local part = script.Parent
local clickDetector = part:WaitForChild("ClickDetector")

---Handles the click event and triggers a random effect
---@param player Player The player who clicked
local function handleClick(player: Player)
	local originalPosition = script.Parent.Position
	local newPosition = part.Position - Vector3.new(part.Position.X, part.Position.Y - 0.02, part.Position.Z)
	part.Position = newPosition
	task.delay(1, function()
		part.Position = originalPosition
	end)
	-- Map of effects and their corresponding messages
	local effects = {
		[1] = {
			message = player.Name .. " va s'exploser !",
			action = function() Events.explodeSelf:FireClient(player) end
		},
		[2] = {
			message = player.Name .. " fait tout exploser !",
			action = function() Events.explodeAll:FireAllClients() end
		},
		[3] = {
			message = player.Name .. " est transformé en poulet !",
			action = function() Events.transformChicken:FireClient(player) end
		},
		[4] = {
			message = player.Name .. " a inversé la gravité !",
			action = function() Events.invertGravity:FireAllClients() end
		},
		[5] = {
			message = player.Name .. " a multiplié les joueurs !",
			action = function() Events.multiplyPlayers:FireAllClients() end
		},
		[6] = {
			message = player.Name .. " a libéré un monstre !",
			action = function() Events.spawnMonster:FireAllClients() end
		},
		[7] = {
			message = player.Name .. " a activé le MODE CHAOS ! 🌪️",
			action = function() Events.chaosMode:FireAllClients() end
		}
	}

	local chance = math.random(1, #effects)
	local effect = effects[chance]
	if effect then
		print(effect.message)
		effect.action()
	end
end

-- Connect the click event
clickDetector.MouseClick:Connect(handleClick)
