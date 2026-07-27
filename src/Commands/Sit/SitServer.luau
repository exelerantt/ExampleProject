return function(Context, DesiredPlayers)
	---@diagnostic disable-next-line: redefined-local
	local DesiredPlayers: { Player } = DesiredPlayers or { Context.Executor }

	for _, DesiredPlayer in pairs(DesiredPlayers) do
		if DesiredPlayer.Character and DesiredPlayer.Character:FindFirstChildWhichIsA("Humanoid") then
			local DesiredCharacter = DesiredPlayer.Character
			local DesiredHumanoid: Humanoid = DesiredCharacter.Humanoid

			DesiredHumanoid.Sit = true
		end
	end
end
