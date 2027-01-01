//////////////////////////////////////
/////////////// SYNDIE ///////////////
//////////////////////////////////////

/datum/round_event_control/drop_troopers_syndicate
	name = "Drop Troopers: Syndicate"
	description = "The Syndicate sends large numbers of drop pod soldiers to fight the station."
	typepath = /datum/round_event/droppod_airraid/syndicate
	weight = 2
	max_occurrences = 2
	min_players = 30
	admin_setup = list()
	//do this later admin_setup = list(/datum/event_admin_setup/multiple_choice/droppod_troopers)
	category = EVENT_CATEGORY_ENTITIES
	track = EVENT_TRACK_MAJOR
	tags = list(TAG_COMMUNAL, TAG_COMBAT, TAG_NPC_ANTAG)

/datum/round_event/droppod_airraid/syndicate
	droppod_density = 3
	enemy_types = list(
		/mob/living/basic/viscerator, \
		/mob/living/basic/trooper/syndicate/melee,\
		/mob/living/basic/trooper/syndicate/melee/sword/space, \
		/mob/living/basic/trooper/syndicate/ranged, \
		/mob/living/basic/trooper/syndicate/ranged/smg, \
		/mob/living/basic/trooper/syndicate/ranged/shotgun/space, \
	)
	boss_types = list(
		/mob/living/basic/trooper/syndicate/melee/sword/space/stormtrooper, \
		/mob/living/basic/trooper/syndicate/ranged/shotgun/space/stormtrooper, \
		/mob/living/basic/trooper/syndicate/ranged/smg/space/stormtrooper, \
	)
	max_boss_pods = 1

	droppod_style = /datum/pod_style/syndicate
	max_droppod_dropdelay = 10
	min_droppod_dropdelay = 30

/datum/round_event/droppod_airraid/syndicate/announce(fake)
	priority_announce("Alert! The Syndicate is sending orbital drop shock troopers to [GLOB.station_name], ETA: [round(time_until_first_wave * 0.1)]. Please brace for impact.", "Incoming Enemy Signatures", 'sound/announcer/alarm/airraid.ogg',color_override = "red")

/datum/round_event/droppod_airraid/syndicate/announce_end()
	priority_announce("The Syndicate attack on [GLOB.station_name] has ceased. Please calmly return to your work tasks.")

///////////// nerfed version for lowpop /////////////
/datum/round_event_control/drop_troopers_syndicate_lesser
	name = "Drop Troopers: Syndicate (Lesser)"
	description = "The Syndicate sends small numbers of drop pod soldiers to fight the station."
	typepath = /datum/round_event/droppod_airraid/syndicate/lesser
	weight = 7
	max_occurrences = 1
	min_players = 12
	var/max_players = 29
	category = EVENT_CATEGORY_ENTITIES
	track = EVENT_TRACK_MAJOR
	tags = list(TAG_COMMUNAL, TAG_COMBAT, TAG_NPC_ANTAG)

/datum/round_event_control/drop_troopers_syndicate_lesser/can_spawn_event(players_amt, allow_magic = FALSE)
	. = ..()
	if(players_amt > max_players)
		return FALSE

/datum/round_event/droppod_airraid/syndicate/lesser
	min_pods_per_wave = 1
	max_pods_per_wave = 3
	spawn_wave_total_lower = 1
	spawn_wave_total_upper = 3
	droppod_density = 1
	boss_types = list()
	max_boss_pods = 0
	time_between_waves = 110 SECONDS
	time_until_first_wave = 200 SECONDS
	min_announcement_delay = -5 SECONDS
	max_announcement_delay = -1 SECONDS
	max_droppod_dropdelay = 50 SECONDS
	min_droppod_dropdelay = 40 SECONDS

/datum/round_event/droppod_airraid/syndicate/lesser/announce(fake)
	priority_announce("Alert! The Syndicate is sending a skirmishing party to [GLOB.station_name], ETA: [round(time_until_first_wave * 0.1)]. Please brace for impact.", "Incoming Enemy Scouts", sound = 'sound/announcer/notice/notice1.ogg', color_override = "orange")

//////////////////////////////////////
/////////////// PIRATE ///////////////
//////////////////////////////////////

/datum/round_event_control/drop_troopers_pirate
	name = "Drop Troopers: Pirates"
	description = "Pirates send large numbers of drop pod soldiers to fight the station."
	typepath = /datum/round_event/droppod_airraid/pirate
	weight = 2
	max_occurrences = 2
	min_players = 30
	admin_setup = list()
	//do this later admin_setup = list(/datum/event_admin_setup/multiple_choice/droppod_troopers)
	category = EVENT_CATEGORY_ENTITIES
	track = EVENT_TRACK_MAJOR
	tags = list(TAG_COMMUNAL, TAG_COMBAT, TAG_NPC_ANTAG)

/datum/round_event/droppod_airraid/
	spawn_wave_total_lower = 3
	spawn_wave_total_upper = 5
	droppod_density = 3
	enemy_types = list(
		/mob/living/basic/trooper/pirate/melee, \
		/mob/living/basic/trooper/pirate/melee/space, \
		/mob/living/basic/trooper/pirate/ranged, \
		/mob/living/basic/trooper/pirate/ranged/space, \
	)
	max_boss_pods = 0

	max_droppod_dropdelay = 10
	min_droppod_dropdelay = 30

/datum/round_event/droppod_airraid/drop_troopers_pirate/announce(fake)
	priority_announce("Alert! A space pirate crew is invading [GLOB.station_name], ETA: [round(time_until_first_wave * 0.1)]. Please brace for impact.", "Incoming Enemy Signatures", 'sound/music/antag/pirate/pirate_start.ogg',color_override = "red")

/datum/round_event/droppod_airraid/drop_troopers_pirate/announce_end()
	priority_announce("The pirate raid on [GLOB.station_name] has ceased. Please calmly return to your work tasks.")

//////////////////////////////////////
//////////////// BOTS ////////////////
//////////////////////////////////////

/datum/round_event_control/drop_troopers_hivebots
	name = "Drop Troopers: Hivebots"
	description = "A fleet of autonomous robot invaders attacks the station."
	typepath = /datum/round_event/droppod_airraid/hivebots
	weight = 2
	max_occurrences = 1
	min_players = 30
	admin_setup = list()
	//admin_setup = list(/datum/event_admin_setup/multiple_choice/droppod_troopers)
	category = EVENT_CATEGORY_ENTITIES
	track = EVENT_TRACK_MAJOR
	tags = list(TAG_COMMUNAL, TAG_COMBAT, TAG_NPC_ANTAG)

/datum/round_event/droppod_airraid/hivebots
	spawn_wave_total_lower = 3
	spawn_wave_total_upper = 5
	droppod_density = 8
	enemy_types = list(
		/mob/living/basic/hivebot/range, \
		/mob/living/basic/hivebot/rapid, \
		/mob/living/basic/hivebot/strong, \
		/mob/living/basic/hivebot/mechanic, \
	)
	max_boss_pods = 0

	droppod_style = /datum/pod_style
	max_droppod_dropdelay = 10
	min_droppod_dropdelay = 30

/datum/round_event/droppod_airraid/hivebots/announce(fake)
	priority_announce("Alert! Unidentified pod signatures have been detected en-route to [GLOB.station_name], ETA: [round(time_until_first_wave * 0.1)]. Please brace for impact.", "Unidentified Drop Pods", sound = 'sound/announcer/notice/notice1.ogg', color_override = "orange")

/datum/round_event/droppod_airraid/hivebots/announce_end()
	priority_announce("The pod fleet colliding into [GLOB.station_name] has ceased. Please calmly return to your work tasks.")
