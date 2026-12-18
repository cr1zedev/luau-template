const RunService = game:GetService 'RunService'

const ripple = require '@packages/ripple'
const vide = require '@packages/vide'

const cleanup = vide.cleanup
const source = vide.source
const createSpring = ripple.createSpring

const function useSpring<T>(initialValue: T, springOptions: ripple.SpringOptions)
	const state = source(initialValue)
	const motion = createSpring(initialValue, springOptions)

	cleanup(function()
		motion:destroy()
	end)
	cleanup(RunService.Heartbeat:Connect(function(dt)
		state(motion:step(dt))
	end))

	return state, motion
end

return useSpring
