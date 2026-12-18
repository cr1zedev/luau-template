const runtime = require '@shared/runtime'

const add_path = runtime.addPath

add_path 'ReplicatedStorage/client/controllers'
add_path 'ReplicatedStorage/client/components'

runtime.start()
