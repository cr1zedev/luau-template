const charm = require '@packages/charm'
const charm_sync = require '@packages/charm-sync'
const datastore = require '@shared/store/datastore'
const events_server = require '@game/ServerScriptService/events-server'
const player_data_service = require '@server/services/player-data-service'
const runtime = require '@shared/runtime'

const charmServer = charm_sync.server

const computed = charm.computed

const function start()
	events_server.charmSync.RequestState.on(function(player: Player)
		charmServer.addSignalsToClient(player, {
			[`playerData{player.User.Id}`] = computed(function()
				return datastore.get(player)
			end),
		})
	end)

	player_data_service.public.addRemovingListener(function(player: Player)
		charmServer.removeClient(player)
	end)

	charmServer.connect(function(client, payloads)
		events_server.charmSync.StatePacket.fire(client, payloads)
	end)
end

return runtime.registerModule {
	start = start,
}
