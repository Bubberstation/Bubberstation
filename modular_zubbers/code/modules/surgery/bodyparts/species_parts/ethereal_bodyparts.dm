// BUBBER EDIT: Re-enable eye color and eye emissive support for Ethereals and Lustrous.

/obj/item/bodypart/head/ethereal
	head_flags = HEAD_HAIR|HEAD_FACIAL_HAIR|HEAD_EYESPRITES|HEAD_EYECOLOR|HEAD_EYEHOLES|HEAD_DEBRAIN

/obj/item/bodypart/leg/left/ethereal
	digitigrade_type = /obj/item/bodypart/leg/left/ethereal/digitigrade

/obj/item/bodypart/leg/right/ethereal
	digitigrade_type = /obj/item/bodypart/leg/right/ethereal/digitigrade

/obj/item/bodypart/leg/left/ethereal/digitigrade
	icon_greyscale = 'modular_zubbers/icons/mob/human/species/ethereal/bodyparts.dmi'
	limb_id = BODYPART_ID_DIGITIGRADE
	base_limb_id = SPECIES_ETHEREAL
	bodyshape = parent_type::bodyshape | BODYSHAPE_DIGITIGRADE
	footprint_sprite = FOOTPRINT_SPRITE_CLAWS
	footstep_type = FOOTSTEP_MOB_CLAW
	bodypart_effects = list(/datum/status_effect/grouped/bodypart_effect/ethereal_glow)

/obj/item/bodypart/leg/right/ethereal/digitigrade
	icon_greyscale = 'modular_zubbers/icons/mob/human/species/ethereal/bodyparts.dmi'
	limb_id = BODYPART_ID_DIGITIGRADE
	base_limb_id = SPECIES_ETHEREAL
	bodyshape = parent_type::bodyshape | BODYSHAPE_DIGITIGRADE
	footprint_sprite = FOOTPRINT_SPRITE_CLAWS
	footstep_type = FOOTSTEP_MOB_CLAW
	bodypart_effects = list(/datum/status_effect/grouped/bodypart_effect/ethereal_glow)
