/datum/train_station/santasworkshop
	name = "Santa's Workshop"
	creator = "ArrisFairburne"

	region = TRAINSTATION_REGION_THUNDRA
	map_path = "_maps/modular_events/christmas/santasfactory.dmm"
	possible_nearstations = list(/datum/train_station/near_station/static_mountaints)

	// You can add a description if you want to enhance the atmosphere
	desc = "You can hear gunshots in the distance. Santa's Factory is in trouble!"

	threat_level = THREAT_LEVEL_DANGEROUS

/datum/train_station/icefishing
	name = "Ice Fishing Hotspot"
	creator = "ArrisFairburne"

	region = TRAINSTATION_REGION_THUNDRA
	map_path = "_maps/modular_events/christmas/icefishing.dmm"
	possible_nearstations = list(/datum/train_station/near_station/static_mountaints)

	// You can add a description if you want to enhance the atmosphere
	desc = "If you look on your right side, you can see a popular tourist destination for ice lake fishing. \
			It's not a front for offshore contraband invasive species breeding operations. It's all perfectly legal."

	threat_level = THREAT_LEVEL_RISKY

/datum/train_station/hotel
	name = "Hotel Trivago"
	creator = "xPokee"

	region = TRAINSTATION_REGION_THUNDRA
	map_path = "_maps/modular_events/christmas/hotel.dmm"
	possible_nearstations = list(/datum/train_station/near_station/static_mountaints)

	desc = "An older motel... You're not sure how it got its name but something about it fills you with soul and nostalgia. \
			Hopefully the sheets are clean and there's no bedbugs!"

	threat_level = THREAT_LEVEL_SAFE

	station_flags = TRAINSTATION_NO_SELECTION | TRAINSTATION_FINAL_STATION

/datum/train_station/cabinalone
	name = "Cabin Alone"
	creator = "OmegaTracing"

	region = TRAINSTATION_REGION_THUNDRA
	map_path = "_maps/modular_events/trainstation/deep_forest.dmm"
	possible_nearstations = list(/datum/train_station/near_station/cabin_alone)

	threat_level = THREAT_LEVEL_DANGEROUS

/datum/train_station/near_station/cabin_alone
	name = "Cabin Alone - Static"
	map_path = "_maps/modular_events/christmas/cabinalone.dmm"
