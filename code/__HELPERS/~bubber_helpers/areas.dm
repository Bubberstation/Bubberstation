GLOBAL_LIST_INIT(ghost_cafe_areas, list(
	/area/misc/condo,
	/area/misc/condo/arcade,
	/area/misc/condo/rain,
	/area/centcom/holding,
	/area/centcom/holding/cafe,
	/area/centcom/holding/cafe/vox,
	/area/centcom/holding/cafe/dorms,
	/area/centcom/holding/cafe/park,
	/area/centcom/holding/cafe/station,
	/area/centcom/holding/cafe/station/service/kitchen,
	/area/centcom/holding/cafe/station/service/kitchen/coldroom,
	/area/centcom/holding/cafe/station/commons/lounge,
	/area/centcom/holding/cafe/station/service/hydroponics,
	/area/centcom/holding/cafe/station/commons/fitness,
	/area/centcom/holding/cafe/station/commons/fitness/locker_room,
	/area/centcom/holding/cafe/station/commons/fitness/recreation/sauna,
	/area/centcom/holding/cafe/station/commons/toilet/shower,
	/area/centcom/holding/cafe/station/commons/toilet,
	/area/centcom/holding/cafe/station/service,
	/area/centcom/holding/cafe/station/service/janitor,
	/area/centcom/holding/cafe/station/service/lawoffice,
	/area/centcom/holding/cafe/station/service/barber,
	/area/centcom/holding/cafe/station/commons/kiosk,
	/area/centcom/holding/cafe/station/medical,
	/area/centcom/holding/cafe/station/medical/psychology,
	/area/centcom/holding/cafe/station/science/robotics/augments,
	/area/centcom/holding/cafe/station/command,
	/area/centcom/holding/cafe/station/command/cap,
	/area/centcom/holding/cafe/station/command/meeting_room,
	/area/centcom/holding/cafe/station/command/cap/private,
	/area/centcom/holding/cafe/station/command/teleporter,
	/area/centcom/holding/cafe/station/maint,
	/area/centcom/holding/cafe/station/security,
	/area/centcom/holding/cafe/station/service/library,
	/area/centcom/holding/cafe/station/engineering,
	/area/centcom/holding/cafe/ruin/icemoon,
	/area/centcom/holding/cafe/ruin/caves,
	/area/centcom/holding/cafe/ruin/ash_walkers,
	/area/centcom/holding/cafe/ruin/xenonest,
	/area/centcom/holding/cafe/beach,
))

/proc/get_random_maintenance_area(on_station = TRUE)
	var/static/list/searched_areas = typecacheof(typesof(/area/station/maintenance))
	var/list/areas = list()
	for(var/area/iterating_area in GLOB.areas)
		if(on_station && !is_station_level(iterating_area.z))
			continue
		if(!is_type_in_typecache(iterating_area, searched_areas))
			continue
		areas += iterating_area
	return pick(areas)
