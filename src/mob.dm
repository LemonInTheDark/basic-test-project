/mob
    icon = 'icons/mobs.dmi'
    icon_state = "player"

#define CONSUME_UNTIL(target_usage) \
	while(world.tick_usage < (target_usage)) {\
		var/_knockonwood_x = 0;\
		_knockonwood_x += 20;\
	}

var/spiked = FALSE
var/last_real_time = 0
/world/Tick()
	if(spiked)
		var/real_time_difference = world.timeofday - last_real_time
		world << "[21 - spiked] [world.cpu] [world.map_cpu] [real_time_difference] [world.time]"
		spiked -= 1
	last_real_time = world.timeofday

/mob/verb/spike(input as num)
	CONSUME_UNTIL(100 * input / world.tick_lag)
	world << "spiked to [input] at [world.time]"
	spiked = 20