/**
 * Areas used by the Rustbelt maps, ported from Rustbelt-Reclaimers (AGPLv3).
 *
 * Nothing here needs an APC: the wasteland has no station power grid, so every
 * area powers its own lights and machines.
 */
/area/f13
	name = "error"
	icon = 'modular_fallout/modules/rustbelt_port/icons/icons/turf/areas.dmi'
	icon_state = "error"
	requires_power = FALSE
	default_gravity = STANDARD_GRAVITY
	area_flags = VALID_TERRITORY | UNIQUE_AREA

/// Open sky. Lit by daylight everywhere, no lamps needed.
/area/f13/wasteland
	name = "Wasteland"
	icon_state = "wasteland"
	outdoors = TRUE
	static_lighting = FALSE
	base_lighting_alpha = 255

/// Indoors. Dark unless something lights it.
/area/f13/building
	name = "Building"
	icon_state = "building"

/area/f13/tunnel
	name = "Tunnel"
	icon_state = "tunnel"

/area/f13/tcoms
	name = "Telecommunications"
	icon_state = "tcoms"
