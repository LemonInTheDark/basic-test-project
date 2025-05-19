/*
	These are simple defaults for your project.
 */

/world
	fps = 10		// 10 frames per second
	icon_size = 32	// 32x32 icon size by default
	view = 7		// show up to 6 tiles outward from center (13x13 view)
	loop_checks = FALSE
	tick_lag = 0.2

// Make objects move 8 pixels per tick when walking

/mob
	step_size = 8

/obj
	step_size = 8

/client
	tick_lag = 0.01

/client/New()
	..()
	world << "[fps]"