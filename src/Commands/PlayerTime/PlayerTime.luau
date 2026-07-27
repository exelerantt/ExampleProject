return {
	Name = "PlayerTime",
	Aliases = { "playeraccountage", "pat", "pt", "playertime" },
	Description = "Gets the AccountAge of a player.",
	Group = "DefaultUtil",
	Args = {
		{
			Type = "player",
			Name = "desiredPlayer",
            Optional = true,
			Description = "The player to check the AccountAge of.",
		},
	},
}