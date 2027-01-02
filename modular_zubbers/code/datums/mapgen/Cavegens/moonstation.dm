/datum/map_generator/cave_generator/moonstation

	weighted_open_turf_types = list(/turf/open/misc/moonstation_sand = 1)
	weighted_closed_turf_types = list(/turf/closed/mineral/random/lunar = 1)

	possible_biomes = list(
		BIOME_LOW_HEAT = list(
			BIOME_LOW_HUMIDITY = /datum/biome/moonstation/surface/holy,
			BIOME_MEDIUM_HUMIDITY = /datum/biome/moonstation/cave,
			BIOME_HIGH_HUMIDITY = /datum/biome/moonstation/surface/water,
			),
		BIOME_MEDIUM_HEAT = list(
			BIOME_LOW_HUMIDITY = /datum/biome/moonstation/cave,
			BIOME_MEDIUM_HUMIDITY = /datum/biome/moonstation/surface,
			BIOME_HIGH_HUMIDITY = /datum/biome/moonstation/surface/water,
			),
		BIOME_HIGH_HEAT = list(
			BIOME_LOW_HUMIDITY = /datum/biome/moonstation/surface,
			BIOME_MEDIUM_HUMIDITY = /datum/biome/moonstation/surface,
			BIOME_HIGH_HUMIDITY = /datum/biome/moonstation/surface/water,
			),
		)

	high_heat_threshold = 0.15
	high_humidity_threshold = 0.15
	biome_stamp_size = 60


/datum/map_generator/cave_generator/moonstation/cave

	weighted_open_turf_types = list(
		/turf/open/misc/moonstation_rock = 1
	)
	weighted_closed_turf_types = list(
		/turf/closed/mineral/random/lunar_cave = 98,
		/turf/closed/mineral/strange_rock/lunar_cave = 2
	)

	possible_biomes = list(
		BIOME_LOW_HEAT = list(
			BIOME_LOW_HUMIDITY = /datum/biome/moonstation/surface,
			BIOME_MEDIUM_HUMIDITY = /datum/biome/moonstation/cave,
			BIOME_HIGH_HUMIDITY = /datum/biome/moonstation/cave/water,
			),
		BIOME_MEDIUM_HEAT = list(
			BIOME_LOW_HUMIDITY = /datum/biome/moonstation/surface,
			BIOME_MEDIUM_HUMIDITY = /datum/biome/moonstation/cave,
			BIOME_HIGH_HUMIDITY = /datum/biome/moonstation/cave/water,
			),
		BIOME_HIGH_HEAT = list(
			BIOME_LOW_HUMIDITY = /datum/biome/moonstation/cave,
			BIOME_MEDIUM_HUMIDITY = /datum/biome/moonstation/cave,
			BIOME_HIGH_HUMIDITY = /datum/biome/moonstation/cave/water,
			),
		)
