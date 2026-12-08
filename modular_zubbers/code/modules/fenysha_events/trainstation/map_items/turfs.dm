/turf/open/indestructible/grass
	name = "grass patch"
	desc = "It's reall grass, touch it."
	icon_state = "grass"

	baseturfs = /turf/open/indestructible/grass
	planetary_atmos = TRUE

	flags_1 = NONE
	bullet_bounce_sound = null
	footstep = FOOTSTEP_GRASS
	barefootstep = FOOTSTEP_GRASS
	clawfootstep = FOOTSTEP_GRASS
	heavyfootstep = FOOTSTEP_GENERIC_HEAVY
	tiled_turf = FALSE
	rust_resistance = RUST_RESISTANCE_ORGANIC

/turf/open/indestructible/grass/Initialize(mapload)
	. = ..()
	spawniconchange()
	AddElement(/datum/element/diggable, /obj/item/stack/ore/glass, 2, worm_chance = 50, \
		action_text = "uproot", action_text_third_person = "uproots")

/turf/open/indestructible/grass/proc/spawniconchange()
	icon_state = "grass[rand(0,3)]"

/turf/open/indestructible/asphalt
	name = "asphalt"
	desc = "Melted down oil can, in some cases, be used to pave road surfaces."
	icon_state = "asphalt"

/turf/open/water/train_fishingwater
	name = "ice lake waters"
	desc = "Some lovely person punched a hole in the ice for you to fish in. How nice!"
	icon_state = "pool_1"

/turf/open/water/train_fishingwater/typea
	baseturfs = /turf/open/water/train_fishingwater/typea
	fishing_datum = /datum/fish_source/river

/turf/open/water/train_fishingwater/typeb
	baseturfs = /turf/open/water/train_fishingwater/typeb
	fishing_datum = /datum/fish_source/ocean

/turf/open/water/train_fishingwater/typec
	baseturfs = /turf/open/water/train_fishingwater/typec
	fishing_datum = /datum/fish_source/ice_fishing

/turf/open/water/train_fishingwater/typed
	baseturfs = /turf/open/water/train_fishingwater/typed
	fishing_datum = /datum/fish_source/tizira

/turf/open/water/hot_spring/special_train_fishingwater
	name = "syndicate contraband spawning grounds"
	desc = "You can see the invasive species rapidly multiplying beneath the water's surface..."
	baseturfs = /turf/open/water/hot_spring/special_train_fishingwater
	fishing_datum = /datum/fish_source/special_train_fishingwater

/datum/fish_source/special_train_fishingwater
	catalog_description = "Syndicate Contraband Spawning Grounds"
	radial_state = "onsen"
	overlay_state = "portal_ocean"
	fish_table = list(
		FISHING_DUD = 10,
		/obj/item/fish/jumpercable = 1
	)
	fish_counts = list(
		/obj/item/fish/jumpercable = 4,
	)
	fish_count_regen = list(
		/obj/item/fish/jumpercable = 4 MINUTES,
	)
	fishing_difficulty = FISHING_DEFAULT_DIFFICULTY + 15
	fish_source_flags = FISH_SOURCE_FLAG_EXPLOSIVE_MALUS
	associated_safe_turfs = list(/turf/open/water)
	safe_turfs_blacklist = list(/turf/open/water/hot_spring, /turf/open/water/beach)
