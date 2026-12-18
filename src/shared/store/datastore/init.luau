const RunService = game:GetService 'RunService'

const charm = require '@packages/charm'
const player_data_template = require '@shared/store/datastore/player-data-template'

const isClient = RunService:IsClient()

export type playerData = typeof(player_data_template)

const function toUserId(player: Player): string
	return `playerData` .. player.User.Id
end

const getData, setData = charm.signal({} :: { [string]: playerData })

const function get(player): playerData
	if isClient then
		return getData() :: playerData
	end
	return getData()[toUserId(player)]
end

const function set(player, data: playerData?)
	setData(function(previous)
		local current = table.clone(previous)

		current[toUserId(player)] = data

		return current
	end)
end

const function selectData(player: Player)
	return function()
		return get(player)
	end
end

const function removeData(player: Player)
	set(player, nil)
end

const function awaitLocalData(player: Player): playerData
	const thread = coroutine.running()

	local data = get(player)

	if data then
		return data
	end

	local cleanup
	cleanup = charm.subscribe(selectData(player), function(state: playerData)
		print(state)
		if not state then
			return
		end
		(cleanup :: () -> ())()

		data = state
		task.spawn(thread)
	end)

	coroutine.yield()

	return data :: any
end

return {
	set = set,
	get = get,
	setData = setData,
	getData = getData,
	removeData = removeData,
	playerDataTemplate = player_data_template,
	awaitLocalData = awaitLocalData,
	selectData = selectData,
}
