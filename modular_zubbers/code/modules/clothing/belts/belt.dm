/obj/item/storage/belt/fannypack
	worn_icon_teshari = 'modular_zubbers/icons/mob/clothing/belts/belts_teshari.dmi'

/obj/item/storage/belt/debug
	name = "technician's belt"
	desc = "Can hold various things, and specifically up to 21 things. You likely shouldn't have this."
	content_overlays = FALSE
	icon = 'modular_zubbers/icons/obj/clothing/belts/belts.dmi'
	icon_state = "bst_belt"
	worn_icon = 'modular_zubbers/icons/mob/clothing/belts/belts.dmi'
	worn_icon_state = "bst_belt"
	worn_icon_teshari = 'modular_zubbers/icons/mob/clothing/belts/belts_teshari.dmi'
	resistance_flags = INDESTRUCTIBLE|LAVA_PROOF|FIRE_PROOF|UNACIDABLE|ACID_PROOF
	strip_delay = 60 SECONDS
	w_class = WEIGHT_CLASS_TINY

	preload = FALSE
	storage_type = /datum/storage/bluespace_belt

/obj/item/storage/belt/debug/PopulateContents()
	new /obj/item/screwdriver/power/debug(src)
	new /obj/item/crowbar/power/debug(src)
	new /obj/item/weldingtool/experimental/debug(src)
	new /obj/item/multitool/abductor/debug(src)
	new /obj/item/construction/rcd/combat/admin(src)
	new /obj/item/pipe_dispenser/bluespace(src)
	new /obj/item/holosign_creator/atmos(src)
	new /obj/item/extinguisher/advanced(src)
	new /obj/item/analyzer/ranged(src)
	new /obj/item/radio/admin(src)

/datum/storage/mothpack
	max_slots = 3
	max_specific_storage = WEIGHT_CLASS_SMALL
	silent = TRUE

/obj/item/storage/belt/mothpack/hyutopi_plush
	name = "stuffable moonshine moth plush"
	desc = "A burnt-smelling stuffed plush bearing the resemblance of a Berry Donk Pocket devouring, perpetually exhausted, twitchy Mothman. \
	The plushie, much like the real deal, will also likely struggle to actually love you back when you give it affection. \
	This one seems to have a clip beneath the wings, revealing a small storage pocket."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	icon_state = "hyutopi-plush"
	inhand_icon_state = "hyuplush"
	worn_icon = 'modular_zubbers/icons/mob/clothing/belts/belts.dmi'
	worn_icon_state = "hyuplushworn"
	storage_type = /datum/storage/mothpack

/obj/item/storage/belt/mothpack/astra_plush
	name = "stuffable stardust moth plush"
	desc = "A plush bearing the resemblance of a certain Mothwoman, always open to lend an antenna for when you need someone to listen. \
	It appears to be covered in a glitter like substance that rubs off and gets everywhere. \
	This one seems to have a clip beneath the wings, revealing a small storage pocket."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	icon_state = "astra-plush"
	inhand_icon_state = "astraplush"
	worn_icon = 'modular_zubbers/icons/mob/clothing/belts/belts.dmi'
	worn_icon_state = "astraplushworn"
	storage_type = /datum/storage/mothpack
