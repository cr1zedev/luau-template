const Players = game:GetService 'Players'
const RunService = game:GetService 'RunService'

const charm = require '@packages/charm'
const datastore = require '@shared/store/datastore'
const player_util = require '@shared/utils/player-util'
const profilestore = require '@game/ServerScriptService/server-packages/profilestore'
const runtime = require '@shared/runtime'

const PlayerStore = profilestore.New('Test', datastore.playerDataTemplate :: any)

type loadedListener = (Player, datastore.playerData) -> ()
type removingListeners = (Player, datastore.playerData) -> ()

const listeners: { [number]: loadedListener } = {}
const removingListeners: { [number]: removingListeners } = {}

--[[
 call it before start runs
]]
const function addListener(callback: loadedListener)
	table.insert(listeners, callback)
end

const function addRemovingListener(callback: removingListeners)
	table.insert(removingListeners, callback)
end

const function LoadProfile(player: Player): profilestore.Profile<datastore.playerData>?
	const profile: profilestore.Profile<datastore.playerData>? =
		PlayerStore:StartSessionAsync('Player_' .. player.User.Id, {
			Cancel = function()
				return player.Parent ~= Players
			end,
		})

	if not profile then
		player:Kick 'Data error occured. Please rejoin.'
		return nil
	end

	profile:AddUserId(player.UserId)
	profile:Reconcile()

	if not player:IsDescendantOf(Players) then
		profile:EndSession()
		return nil
	end

	profile.OnSessionEnd:Connect(function()
		player:Kick 'Data error occured. Please rejoin.'
	end)

	return profile
end

const function onPlayer(player: Player)
	const profile = LoadProfile(player)
	if not profile then
		return
	end

	datastore.set(player, profile.Data)

	const cleanup = charm.subscribe(datastore.selectData(player), function(current)
		if not current then
			return
		end
		profile.Data = current
	end)

	const function cleanupClosure()
		cleanup()
		datastore.removeData(player)
		profile:EndSession()
	end

	const promise = player_util.promisePlayerDisconnected(player)

	if not promise then
		cleanupClosure()
		return
	end

	promise:andThen(function()
		cleanupClosure()
	end)

	for _, callbacks in listeners do
		task.spawn(callbacks, player, datastore.get(player))
	end
end

const function onPlayerLeaving(player: Player)
	const data = datastore.get(player)

	if not data then
		return
	end

	for _, listener in removingListeners do
		task.spawn(listener, player, data)
	end
end

const function loadMissedPlayers()
	for _, player in Players:GetPlayers() do
		task.spawn(onPlayer, player)
	end
end

const function start()
	Players.PlayerAdded:Connect(onPlayer)
	Players.PlayerRemoving:Connect(onPlayerLeaving)
	loadMissedPlayers()
end

return runtime.registerModule {
	start = start,
	public = {
		addListener = addListener,
		addRemovingListener = addRemovingListener,
	},
}
