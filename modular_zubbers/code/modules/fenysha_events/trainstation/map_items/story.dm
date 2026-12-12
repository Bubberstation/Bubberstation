/obj/item/keycard/important/trainstation
	color = COLOR_GOLD

/obj/item/keycard/important/trainstation/lab_key
	name = "laboratory keycard"
	desc = "A high-clearance keycard that grants access to the laboratory complex."


/obj/structure/prop/big/bigdice/radiosphere
	name = "Radiosphere"
	desc = "An enormous complex of sensors and signal amplifiers, encased in a shell resembling a perfectly symmetrical octahedron. A faint, constant hum emanates from the object - like the distant whisper of the airwaves."
	icon = 'modular_zubbers/icons/fenysha_events/structures/radiosphere.dmi'
	icon_state = "main"
	density = TRUE
	uses_integrity = FALSE
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF | FREEZE_PROOF
	flags_1 = SUPERMATTER_IGNORES_1
	pixel_x = -240
	pixel_y = -32

	plane = MASSIVE_OBJ_PLANE
	appearance_flags = LONG_GLIDE


/obj/effect/decal/fakelattice/passthru
	density = FALSE

/obj/effect/decal/fakelattice/passthru/Initialize(mapload)
	. = ..()
	density = FALSE

/obj/effect/decal/fakelattice/passthru/roof
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF | FREEZE_PROOF
	flags_1 = SUPERMATTER_IGNORES_1
	layer = ABOVE_ALL_MOB_LAYER
	density = FALSE

/obj/structure/prop/big/khara_capsule
	name = "???"
	desc = "What the fuck is that!"

	icon = 'modular_zubbers/icons/fenysha_events/_prefabs/artifacts_64x32.dmi'
	icon_state = "autocloner_process"

	density = TRUE
	opacity = FALSE
	uses_integrity = FALSE
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF | FREEZE_PROOF
	flags_1 = SUPERMATTER_IGNORES_1

/turf/open/cliff/dam_wall
	name = "Dam wall"
	desc = "The wall of this now-frozen dam. Looks nigh-impenetrable to damage."
	icon = 'modular_zubbers/icons/turf/floors/tram.dmi'
	base_icon_state = "tram_platform"
	icon_state = "tram_platform"

/obj/effect/turf_decal/full_dark_tile
	name = "black floor"
	icon = 'icons/turf/floors.dmi'
	icon_state = "black"
	alpha = 150

/obj/effect/turf_decal/full_dark_tile/half_bright
	alpha = 80


/obj/item/paper/crumpled/ruins/snowdin/dontdeadopeninside
	name = "scribbled note"
	default_raw_text = {"If you're reading this: GET OUT! The mining go on here has unearthed something that was once-trapped by the layers of ice on this hell-hole. The overseer and Jouslen have gone missing. The officer is
		keeping the rest of us on lockdown and I swear to god I keep hearing strange noises outside the walls at night. The gateway link has gone dead and without a supply of resources from Central, we're left
		for dead here. We haven't heard anything back from the mining squad either, so I can only assume whatever the fuck they unearthed got them first before coming for us. I don't want to die here..."}
