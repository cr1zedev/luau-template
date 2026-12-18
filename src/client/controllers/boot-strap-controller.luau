const runtime = require '@shared/runtime'

const function start() end

return runtime.registerModule {
	start = start,
	priority = runtime.priorities.first,
}
