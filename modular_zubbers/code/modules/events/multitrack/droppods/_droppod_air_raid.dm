/datum/round_event/droppod_airraid
	start_when = 50
	end_when = 999
	announce_when = 1

	/// minimum and maximum pods per wave
	var/min_pods_per_wave = 2
	var/max_pods_per_wave = 5
	/// Lower and upper bounds of how many spawn waves to send in
	var/spawn_wave_total_lower = 0
	var/spawn_wave_total_upper = 0
	/// What wave are we currently on?
	var/current_wave = 1
	/// Which wave are we going to announce next?
	var/wave_to_announce = 1
	/// Complete list of valid droppod areas
	var/static/list/valid_spawn_areas
	/// Selected spawn areas for this event to drop mobs into
	var/list/selected_spawn_areas = list()
	/// Number of spawns in a drop pod
	var/droppod_density = 0
	/// Enemy types; spawn during normal waves
	var/list/enemy_types = list()
	/// Boss types; spawns during the final wave, if this has contents
	var/list/boss_types = list()
	/// Max droppods per wave
	var/max_droppods_per_wave = 5
	/// Maximum number of boss pods to send in the final wave
	var/max_boss_pods = 1

	/// Time between waves
	var/time_between_waves = 50 SECONDS
	/// Delay until first round hits
	var/time_until_first_wave = 120 SECONDS
	/// Randomized time in how soon/late the next wave announcement is
	var/min_announcement_delay = -45 SECOONDS
	var/max_announcement_delay = -1 SECONDS
	/// Time after last wave lands to announce that event is done
	var/delay_until_announce_ending = 20 SECONDS
	/// how long after the last wave to announce that it's over
	var/end_announcement_delay = 30 SECONDS

	/// Style of droppod to send
	var/datum/pod_style/droppod_style
	/// min and max time for droppods to send (for how long they take to reach destination)
	var/max_droppod_dropdelay = 10
	var/min_droppod_dropdelay = 30

	//admin override spawn areas
	var/list/admin_override_selected_spawn_areas

/datum/round_event/droppod_airraid/setup()
	generate_valid_areas()
	choose_droppod_areas()

/datum/round_event/droppod_airraid/proc/generate_valid_areas()
	if(isnull(valid_spawn_areas))
		//areas that are always OK to be attacked
		var/static/list/whitelisted_areas = typecacheof(list(/area/station/engineering/break_room))

		//areas that will never be attacked (unless they are exactly part of the whitelist)
		var/static/list/blacklisted_areas = typecacheof(list(
			/area/station/ai/satellite/chamber,
			/area/station/ai/upload/chamber,
			/area/station/engineering,
			/area/shuttle,
			/area/station/solars,
			/area/station/maintenance,
		))
		blacklisted_areas += GLOB.expected_erp_areas.Copy()

		valid_spawn_areas = typecache_filter_list(GLOB.areas, make_associative(GLOB.the_station_areas) - blacklisted_areas + whitelisted_areas)

/datum/round_event/droppod_airraid/proc/choose_droppod_areas()
	if(!isnull(admin_override_selected_spawn_areas) && length(admin_override_selected_spawn_areas) > 0)
		selected_spawn_areas = admin_override_selected_spawn_areas
	else
		var/number_waves_to_send = rand(spawn_wave_total_lower, spawn_wave_total_upper)
		while(length(selected_spawn_areas) < number_waves_to_send)
			selected_spawn_areas += pick(valid_spawn_areas)

/datum/round_event/droppod_airraid/start()
	schedule_next_wave(time_until_first_wave)

/datum/round_event/droppod_airraid/proc/schedule_next_wave(delay)
	if(!is_event_over())
		addtimer(CALLBACK(src, PROC_REF(send_droppod_wave)), delay)
		addtimer(CALLBACK(src, PROC_REF(announce_wave)), delay + rand(min_announcement_delay, max_announcement_delay))
	else
		addtimer(CALLBACK(src, PROC_REF(end_event)), end_announcement_delay)

/datum/round_event/droppod_airraid/proc/is_event_over()
	return current_wave > length(selected_spawn_areas)

/datum/round_event/droppod_airraid/proc/announce_wave()
	priority_announce(get_announce_wave_text())

/datum/round_event/droppod_airraid/proc/get_announce_wave_text()
	var/area/myarea = selected_spawn_areas[wave_to_announce]
	return "Drop Pod trajectories calculated enroute to: [myarea.name]"

/datum/round_event/droppod_airraid/proc/send_droppod_wave()
	var/list/droppod_list
	var/number_bosspods_sent = 0

	droppod_list = generate_droppods()
	var/pod
	for(var/i = 1; i <= droppod_list.len; i ++)
		pod = droppod_list[i]
		if(current_wave == length(selected_spawn_areas) && number_bosspods_sent < max_boss_pods)
			fill_bosspod(pod)
			number_bosspods_sent ++
		else
			fill_droppod(pod)
	send_droppods(droppod_list)
	after_wave(length(droppod_list))

/datum/round_event/droppod_airraid/proc/generate_droppods()
	. = list()
	var/number_droppods = get_droppod_count()
	for(var/i = 0; i < number_droppods; i ++)
		. += generate_one_droppod()

/datum/round_event/droppod_airraid/proc/get_droppod_count()
	return min(current_wave + min_pods_per_wave - 1, max_pods_per_wave)

/datum/round_event/droppod_airraid/proc/get_current_wave() as /area
	return selected_spawn_areas[current_wave]

/datum/round_event/droppod_airraid/proc/generate_one_droppod()
	var/obj/structure/closet/supplypod/pod = new /obj/structure/closet/supplypod
	pod.set_style(droppod_style)
	pod.delays[POD_TRANSIT] = rand(min_droppod_dropdelay, max_droppod_dropdelay)
	pod.explosionSize = list(0,0,0,1)
	return pod

/datum/round_event/droppod_airraid/proc/fill_droppod(obj/structure/pod)
	for(var/i = 0; i < droppod_density; i ++)
		new_enemy_spawn(pod)

/datum/round_event/droppod_airraid/proc/new_enemy_spawn(obj/pod)
	. = pick(enemy_types)
	. = new .(pod)

/datum/round_event/droppod_airraid/proc/fill_bosspod(obj/structure/pod)
	for(var/i = 0; i < droppod_density; i ++)
		if(i == 0 && boss_types.len > 0)
			new_boss_spawn(pod)
		else
			new_enemy_spawn(pod)

/datum/round_event/droppod_airraid/proc/new_boss_spawn(obj/pod)
	. = pick(boss_types)
	. = new .(pod)

/datum/round_event/droppod_airraid/proc/send_droppods(droppod_list)
	var/turf/landing_zone
	for(var/obj/structure/closet/supplypod/pod in droppod_list)
		landing_zone = get_landing_zone()
		new /obj/effect/pod_landingzone(landing_zone, pod)

/datum/round_event/droppod_airraid/proc/get_landing_zone(area/to_send)
	var/list/turf/valid_turfs = get_area_turfs(get_current_wave())
	//Only target non-dense turfs to prevent wall-embedded pods
	for(var/i in valid_turfs)
		var/turf/T = i
		if(T.density)
			valid_turfs -= T
	return pick(valid_turfs)

/datum/round_event/droppod_airraid/proc/after_wave()
	var/static/mutable_appearance/target_appearance = mutable_appearance('icons/obj/supplypods_32x32.dmi', "LZ")
	var/turf/ghost_target_turf = pick(get_area_turfs(get_current_wave()))
	notify_ghosts("A droppod wave is attacking [get_current_wave().name]!", source = ghost_target_turf, header = "Invasion in progress", alert_overlay = target_appearance)
	current_wave++
	schedule_next_wave(time_between_waves)

/datum/round_event/droppod_airraid/proc/end_event()
	announce_end()
	end_when = activeFor

/datum/round_event/droppod_airraid/proc/announce_end()
	stack_trace("[src] lacks an end announcement!")

/////////////// adminbus customization ///////////////

///TODO: implement type dictionary stuff at tgui checkboxes, it currently sets choices as strings instead of as areas and this is not viable for this event
/*
/datum/event_admin_setup/multiple_choice/droppod_troopers
	input_text = "Select locations to send the droppods."
	min_choices = 0

/datum/event_admin_setup/multiple_choice/droppod_troopers/prompt_admins()
	var/customize_mutations = tgui_alert(usr, "Select locations?", event_control.name, list("Custom", "Random", "Cancel"))
	switch(customize_mutations)
		if("Custom")
			. = ..()
		if("Cancel")
			return ADMIN_CANCEL_EVENT
		else
			//nothing happens, use the round_event code to gen random locations
			choices = list()

/datum/event_admin_setup/multiple_choice/droppod_troopers/get_options()
	return typecache_filter_list(GLOB.areas, make_associative(GLOB.the_station_areas))

/datum/event_admin_setup/multiple_choice/droppod_troopers/apply_to_event(datum/round_event/droppod_airraid/event)
	if(length(choices) > 0)
		for(var/i = 1; i <= length(choices); i ++)
			choices[i] = choices[i][1]
		event.admin_override_selected_spawn_areas = choices
		*/
