local Players = game:GetService("Players")

local coin = workspace:WaitForChild("Coin")
local RESPAWN_SECONDS = 3
local available = true

-- Give each player a score, shown in the list at the top right
local function addScore(player)
	if player:FindFirstChild("leaderstats") then
		return
	end

	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"

	local points = Instance.new("IntValue")
	points.Name = "Points"
	points.Parent = leaderstats

	leaderstats.Parent = player
end

Players.PlayerAdded:Connect(addScore)
for _, player in Players:GetPlayers() do
	addScore(player)
end

-- When a player touches the coin, give 1 point and hide it for a moment
coin.Touched:Connect(function(hit)
	local character = hit.Parent
	local player = Players:GetPlayerFromCharacter(character)
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not available or not player or not humanoid or humanoid.Health <= 0 then
		return
	end

	available = false
	player.leaderstats.Points.Value += 1
	coin.Transparency = 1

	task.wait(RESPAWN_SECONDS)
	coin.Transparency = 0
	available = true
end)
