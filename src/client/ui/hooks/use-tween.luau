const RunService = game:GetService 'RunService'

const ripple = require '@packages/ripple'
const vide = require '@packages/vide'

const source = vide.source
const cleanup = vide.cleanup
const createTween = ripple.createTween

const function useTween<T>(initialValue: T, tweenOptions: ripple.TweenOptions)
	const state = source(initialValue)
	const motion = createTween(initialValue, tweenOptions)

	cleanup(function()
		motion:destroy()
	end)
	cleanup(RunService.Heartbeat:Connect(function(dt)
		state(motion:step(dt))
	end))

	return state, motion
end

return useTween
