-- This is a script you would create in ServerScriptService, for example
local ServerStorage = game:GetService("ServerStorage")
local Cmdr = require(ServerStorage.ServerPackages.cmdr) -- e.g. ServerScriptService.Packages.Cmdr
-- DO note that I'd prefer to store ServerPackages inside of ServerStorage, we will show how to modify that now.

Cmdr.Registry:RegisterDefaultCommands() -- Optional: This loads the default set of commands that Cmdr comes with.
-- Cmdr.Registry:RegisterCommandsIn(ServerScriptService.CmdrCommands) -- Optional: Register commands from your own folder.
-- You can also register types or hooks here: read on or check the API reference!

Cmdr.Registry:RegisterCommandsIn(ServerStorage.Commands)