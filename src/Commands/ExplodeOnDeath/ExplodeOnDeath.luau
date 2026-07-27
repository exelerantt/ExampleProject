return {
	Name = "explodeondeath",
	Aliases = { "eod", "explodedeath", "deathexplode" },
	Description = "Hooks a player to explode on death, or when their Humanoid's health reaches 0.",
	Group = "Admin",
	Args = {
		{
			Type = "players",
			Name = "to",
            Optional = true,
			Description = "The players to explode on death.",
		},
	},
}