/**
 * Map objects from Rustbelt-Reclaimers that only made sense with systems we don't
 * have yet. They are defined so the maps load cleanly, and remove themselves at round start.
 */

/// Deadbolts were attached to simple doors on map load; our simple doors have no locks yet.
/obj/item/lock_bolt/Initialize(mapload)
	..()
	return INITIALIZE_HINT_QDEL
