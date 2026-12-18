const ripple = require '@packages/ripple'

const springs = {
	ripple = ripple.config,

	responsive = {
		tension = 600,
		friction = 20,
	} :: ripple.SpringOptions,

	bubbly = {
		tension = 300,
		friction = 50,
		mass = 1.2,
	} :: ripple.SpringOptions,

	fast = {
		friction = 20,
		tension = 500,
		mass = 0.1,
		velocity = 0.01,
	} :: ripple.SpringOptions,
}

return springs
