/*
	These are simple defaults for your project.
 */

/world
	fps = 60		// 25 frames per second
	icon_size = 32	// 32x32 icon size by default

	map_format = SIDE_MAP
	view = 7		// show up to 6 tiles outward from center (13x13 view)

/world/New()
	. = ..()
	loop_forever_start()

var/print_loop = FALSE

/mob/verb/print()
	print_loop = TRUE

/proc/loop_forever_start()
	set waitfor = FALSE
	loop_forever()

/proc/loop_forever()
	while(TRUE)
		if(print_loop)
			print_loop = FALSE
			count_chain()
		sleep(world.tick_lag)

/mob/verb/print_start()
	test_print()

/mob/proc/test_print()
	print_middleman()

/mob/verb/print_middleman()
	count_chain()

/proc/count_chain()
	var/list/proc_path_to_count = list()
	var/crashed = FALSE
	try
		var/callee/stack_entry = caller
		while(!isnull(stack_entry))
			proc_path_to_count[stack_entry.proc] += 1
			world << "Counted One [stack_entry.proc]"
			stack_entry = stack_entry.caller
			if(world.tick_usage > 100)
				sleep(world.tick_lag)
	catch
		//union job.
		crashed = TRUE

	var/list/text = list()
	text += "-- Stack Info [crashed ? "(Crashed, may be missing info)" : ""]:"
	for(var/path in proc_path_to_count)
		text += "[path] = [proc_path_to_count[path]]"
	world << jointext(text, "\n")
