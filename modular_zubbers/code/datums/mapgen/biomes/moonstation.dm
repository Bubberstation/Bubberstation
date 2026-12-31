/datum/biome/moonstation
	open_turf_type = /turf/open/misc/moonstation_sand
	closed_turf_type = /turf/closed/mineral/random/lunar
	mob_exclusion_radius = 9

/datum/biome/moonstation/surface

	fauna_density = 3
	flora_density = 2.5
	feature_density = 0.25

	fauna_types = list(
		/mob/living/basic/mining/cazador = 10,
		/mob/living/basic/mining/scorpion = 40,
		/obj/effect/decal/cleanable/ants/fire = 50,
		/mob/living/basic/mining/moonsnake = 20
	)

	flora_types = list(
		/obj/structure/flora/scrap = 10,
		/obj/structure/flora/ash/cacti = 20,
		/obj/structure/flora/bush/ferny = 5,
		/obj/structure/flora/bush/grassy/style_random = 1,
		/obj/structure/flora/bush/leavy/style_random = 1,
		/obj/structure/flora/bush/sparsegrass/style_random = 3,
		/obj/structure/flora/bush/stalky/style_random = 5
	)

	feature_types = list(
		/obj/structure/geyser/random = 4,
		/obj/structure/antfarm/natural = 1
	)

/datum/biome/moonstation/surface/water
	open_turf_type = /turf/open/water/moonstation/surface
	flora_density = 0
	feature_density = 0
	fauna_types = list(
		/mob/living/basic/mining/cazador = 1
	)

/datum/biome/moonstation/surface/holy
	open_turf_type = /turf/open/openspace/moonstation
	flora_density = 0
	feature_density = 0
	fauna_types = list(
		/mob/living/basic/mining/cazador = 1
	)

/datum/biome/moonstation/cave

	open_turf_type = /turf/open/misc/moonstation_rock
	closed_turf_type = /turf/closed/mineral/random/lunar_cave

	fauna_density = 3
	flora_density = 2.5
	feature_density = 0.25

	fauna_types = list(
		/mob/living/basic/mining/basilisk = 20,
		/obj/effect/spawner/random/lavaland_mob/goliath = 10,
		/mob/living/basic/mining/watcher = 30,
		/mob/living/basic/mining/brimdemon = 10,
		/obj/structure/spawner/mining/goliath = 3,
		/mob/living/basic/mining/moonsnake = 20
	)

	flora_types = list(
		/obj/structure/flora/rock/style_random = 20,
		/obj/structure/flora/rock/pile/style_random = 20,
		/obj/structure/flora/ash/cap_shroom = 10,
		/obj/structure/flora/ash/leaf_shroom = 5,
		/obj/structure/flora/ash/stem_shroom = 5,
		/obj/structure/flora/ash/tall_shroom = 5
	)

	feature_types = list(
		/obj/structure/geyser/chiral_buffer = 10,
		/obj/structure/geyser/hollowwater = 10,
		/obj/structure/geyser/plasma_oxide = 10,
		/obj/structure/geyser/protozine = 10,
		/obj/structure/geyser/random = 2,
		/obj/structure/geyser/wittel = 10,
		/obj/structure/ore_vent/random/moonstation/cave = 1
	)

/datum/biome/moonstation/cave/water
	open_turf_type = /turf/open/water/moonstation
	flora_density = 0
	feature_density = 0
	fauna_types = list(
		/mob/living/basic/carp = 20,
		/mob/living/basic/carp/mega = 1

	)
