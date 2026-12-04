/// How long a fire effect (hotspot) lasts now that SSair no longer processes and removes them.
#define FALLOUT_HOTSPOT_LIFETIME (2 SECONDS)

/**
 * Atmospherics never runs.
 *
 * SSair still initializes, so pipes, vents and other atmos machinery build their
 * networks and nothing that expects them errors out. But it no longer simulates
 * anything: no gas spreading, no pressure, no fires spreading, no atmos machines
 * working. Turf air stays fixed (see fixed_gas_mixture.dm).
 *
 * The only job left each tick is keeping turf neighbour links up to date when walls,
 * doors or windows change, because smoke, liquids and similar effects spread through them.
 */
/datum/controller/subsystem/air/fire(resumed = FALSE)
	if(length(adjacent_rebuild))
		process_adjacent_rebuild()

/**
 * Replaces the upstream version. We still link every open turf to its neighbours
 * (atmos_adjacent_turfs), because smoke, liquids, flamethrowers and others spread
 * through those links. But we skip the second half, which compares the air of
 * neighbouring turfs and tries to even out differences: with fixed air nothing can
 * ever even out, and on Icebox that wasted ~15 seconds of every startup.
 */
/datum/controller/subsystem/air/setup_allturfs()
	times_fired++
	active_turfs.Cut()
	// Counts down as we sleep; see the upstream proc for why adjacency needs this.
	var/time = -1
	for(var/turf/setup as anything in ALL_TURFS())
		if(!setup.init_air)
			continue
		setup.Initalize_Atmos(time)
		if(CHECK_TICK)
			time--

/**
 * Hotspots (fire effects) are normally cooled down and deleted by SSair.
 * Without it they would burn forever, so they go out on their own after a moment.
 * Things that spawn them directly (flamethrowers, igniters, etc.) still set things alight.
 */
/obj/effect/hotspot/Initialize(mapload, starting_volume, starting_temperature)
	. = ..()
	if(. == INITIALIZE_HINT_QDEL)
		return
	QDEL_IN(src, FALLOUT_HOTSPOT_LIFETIME)

#undef FALLOUT_HOTSPOT_LIFETIME
