local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SignalModule = require(ReplicatedStorage.Packages.signal)

local function CreateExplosionSignal(PlayerToExplode: Player)
	local CharacterToExplode = PlayerToExplode.Character
	local Humanoid: Humanoid = CharacterToExplode:FindFirstChildWhichIsA("Humanoid")
	local ExplosionSignal = SignalModule.Wrap(Humanoid.Died)

	ExplosionSignal:Connect(function()
		local CurrentPosition = CharacterToExplode:GetPivot().Position

		local Explosion = Instance.new("Explosion")
		Explosion.Parent = CharacterToExplode
		Explosion.Position = CurrentPosition
		Explosion.BlastPressure = 0
		Explosion.BlastRadius = 0
	end)

	return ExplosionSignal
end

return function(Context, Players: { Players })
	---@diagnostic disable-next-line: redefined-local
	local Players = Players or { Context.Executor }

	for _, Player in pairs(Players) do
		local ExplosionSignal = CreateExplosionSignal(Player)

		Player.CharacterAdded:Once(function()
			 ExplosionSignal:Destroy()
		end)
	end
end
