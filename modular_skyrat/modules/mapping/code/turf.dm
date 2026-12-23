// Modular turf stuff

// Reskinned soil to make it look like its turf, but its not!
/obj/machinery/hydroponics/soil/fake_turf
	desc = "A patch of fertile soil that you can plant stuff in."
	icon = 'icons/turf/floors.dmi' // This makes it look like the dirt floor
	icon_state = "dirt"
	layer = LOW_FLOOR_LAYER
	plane = FLOOR_PLANE
	self_sustaining = 1
	pixel_z = 0

/turf/closed/indestructible/normal_wall
	name = "wall"
	icon = 'modular_zubbers/icons/turf/walls/wall.dmi'
	icon_state = "wall-0"
	base_icon_state = "wall"
	smoothing_flags = SMOOTH_BITMASK
	smoothing_groups = SMOOTH_GROUP_WALLS + SMOOTH_GROUP_CLOSED_TURFS
	canSmoothWith = SMOOTH_GROUP_AIRLOCK + SMOOTH_GROUP_WINDOW_FULLTILE + SMOOTH_GROUP_WALLS

/turf/closed/indestructible/fakedoor/blast_door
	name = /obj/machinery/door/poddoor::name
	desc = /obj/machinery/door/poddoor::desc
	icon = /obj/machinery/door/poddoor::icon
	icon_state = /obj/machinery/door/poddoor::icon_state

/turf/open/skyline
	name = "long way down"
	icon = 'modular_skyrat/master_files/icons/obj/skyscraper/background.dmi'
	icon_state = "0,34"
	base_icon_state = "0,34"

// Don't let things enter if they can't fly
/turf/open/skyline/Enter(atom/movable/movable, atom/oldloc)
	. = ..()
	if(.)
		if(HAS_TRAIT(src, TRAIT_CHASM_STOPPED)) // lets people walk on catwalks and such
			return
		return HAS_TRAIT(movable, TRAIT_MOVE_FLYING) || HAS_TRAIT(movable, TRAIT_MOVE_FLOATING)

/turf/open/mountainside
	name = "mountainside"
	icon = 'modular_skyrat/master_files/icons/obj/medieval/background_mountainside.dmi'
	icon_state = "0,0"
	base_icon_state = "0,0"

// Hotel Turf

/turf/open/indestructible/hoteltile/cafeteria
	icon_state = "cafeteria"

/turf/open/indestructible/hoteltile/darkfull
	icon_state = "darkfull"

/turf/open/indestructible/hoteltile/floor
	icon_state = "floor"

/turf/open/indestructible/hoteltile/white
	icon_state = "white"

/turf/open/indestructible/hoteltile/plating
	icon_state = "plating"

/turf/open/indestructible/hoteltile/carpet_royalblack255
	icon = 'icons/turf/floors/carpet_royalblack.dmi'
	icon_state = "carpet_royalblack-255"
	base_icon_state = "carpet_royalblack"
