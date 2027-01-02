/datum/map_template/ruin/moon
	prefix = "_maps/RandomRuins/MoonRuins/"
	cost = 1
	allow_duplicates = FALSE

/datum/map_template/ruin/moon/surface
	ruin_type = ZTRAIT_MOONSTATION_SURFACE_RUINS
	default_area = /area/moonstation/surface/unexplored

/datum/map_template/ruin/moon/underground
	ruin_type = ZTRAIT_MOONSTATION_RUINS
	default_area = /area/moonstation/underground/unexplored

/datum/map_template/ruin/moon/surface/shatter
	id = "sand_shatter"
	suffix = "sand_shatter.dmm"
	name = "Moon-Surface Shattered Temple Fragment"
	description = "An ancient fragment of a long gone temple. Its crumbling form can barely provide shelter from the elements"

/datum/map_template/ruin/moon/underground/cazador_nest
	id = "cazador_nest"
	suffix = "cazador_nest.dmm"
	name = "Moon-Underground Cazador Nest"
	description = "A nest built by Cazadors in the moonstation underground. It has already claimed some victims."

/datum/map_template/ruin/moon/surface/oasis
	id = "oasis"
	suffix = "oasis.dmm"
	name = "Moon-Surface Oasis"
	description = "An oasis on the surface of the moon housing a very peculiar tree. One shaped like a podperson..."
