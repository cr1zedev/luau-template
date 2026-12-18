const Players = game:GetService 'Players'

const charm_sync = require '@packages/charm-sync'
const datastore = require '@shared/store/datastore'
const events_client = require '@game/ReplicatedStorage/events-client'
const runtime = require '@shared/utils/runtime'

const charmClient = charm_sync.client

const player = Players.LocalPlayer

const function start()
	charmClient.addSignals {
		[`playerData{player.User.Id}`] = datastore.setData,
	}

	events_client.charmSync.StatePacket.on(function(data)
		print(data)
		charmClient.patch(data)
		print(datastore.get(player))
	end)

	events_client.charmSync.RequestState.fire()
end

return runtime.registerModule {
	start = start,
}
