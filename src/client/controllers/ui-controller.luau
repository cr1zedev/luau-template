const app = require '@client/ui/app'
const datastore = require '@shared/store/datastore'
const player_util = require '@shared/utils/player-util'
const runtime = require '@shared/utils/runtime'
const vide = require '@packages/vide'

const player = player_util.getLocalPlayer()
const mount = vide.mount

const function start()
	datastore.awaitLocalData(player)
	mount(app, player:WaitForChild 'PlayerGui')
end

return runtime.registerModule {
	start = start,
}
