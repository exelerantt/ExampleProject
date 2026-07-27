return function(Context, DesiredPlayer)
	---@diagnostic disable-next-line: redefined-local
	local DesiredPlayer = DesiredPlayer or Context.Executor

	return DesiredPlayer.AccountAge
end
