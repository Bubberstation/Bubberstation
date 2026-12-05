/datum/train_station/santasworkshop
	name = "Santa's Workshop"
	creator = "ArrisFairburne"

	region = TRAINSTATION_REGION_THUNDRA
	map_path = "_maps/modular_events/christmas/santasfactory.dmm"
	possible_nearstations = list(/datum/train_station/near_station/static_mountaints)

	// You can add a description if you want to enhance the atmosphere
	desc = "You can hear gunshots in the distance. Santa's Factory is in trouble!"

/datum/train_station/hotel
	name = "Hotel Trivago"
	creator = "xPokee"

	region = TRAINSTATION_REGION_THUNDRA
	map_path = "_maps/modular_events/christmas/hotel.dmm"
	possible_nearstations = list(/datum/train_station/near_station/static_mountaints)

	desc = "An older motel... You're not sure how it got its name but something about it fills you with soul and nostalgia. \
			Hopefully the sheets are clean and there's no bedbugs!"

	station_flags = TRAINSTATION_NO_SELECTION | TRAINSTATION_FINAL_STATION
