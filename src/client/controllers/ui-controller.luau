const ReplicatedStorage = game:GetService 'ReplicatedStorage'

const app = require(ReplicatedStorage.client.ui.app)
const datastore = require(ReplicatedStorage.shared.store.datastore)
const player_util = require(ReplicatedStorage.shared.utils['player-util'])
const runtime = require(ReplicatedStorage.shared.utils.runtime)
const vide = require(ReplicatedStorage.packages.vide)

const player = player_util.getLocalPlayer()
const mount = vide.mount

const function start()
	datastore.awaitLocalData(player)
	mount(app, player:WaitForChild 'PlayerGui')
end

return runtime.registerModule {
	start = start,
}
