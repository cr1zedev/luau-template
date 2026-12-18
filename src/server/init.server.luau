const runtime = require '@shared/runtime'

const add_path = runtime.addPath

add_path 'ServerScriptService/server/services'
add_path 'ServerScriptService/server/components'

runtime.start()
