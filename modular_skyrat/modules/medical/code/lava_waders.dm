/obj/structure/closet/secure_closet/paramedic/PopulateContents()
	..()

	var/list/items_inside = list(
		/obj/item/storage/medkit/emergency = 1,
		/obj/item/storage/box/bandages = 1,
		/obj/item/pinpointer/crew = 1,
		/obj/item/storage/belt/medical/paramedic = 1,
		/obj/item/radio/headset/headset_med = 2,
		/obj/item/emergency_bed = 2,
		/obj/item/storage/bag/garment/paramedic = 2,
		/obj/item/clothing/shoes/galoshes/lava = 1, // Adds lava galoshes to paramedic lockers
	)
	generate_items_inside(items_inside,src)

/obj/item/clothing/shoes/galoshes/lava
	name = "lava galoshes"
	desc = "A pair of lava-proof red rubber boots, designed to aid recovery on hostile landscapes."
	resistance_flags = FIRE_PROOF | LAVA_PROOF
	armor_type = /datum/armor/shoes_galoshes/lava
	clothing_traits = list(TRAIT_LAVA_IMMUNE)
	icon = 'modular_skyrat/modules/medical/icons/obj/shoes.dmi'
	icon_state = "galoshes_lava"
	worn_icon = 'modular_skyrat/modules/medical/icons/mob/feet.dmi'
	worn_icon_state = "galoshes_lava"
	lefthand_file = 'modular_skyrat/modules/medical/icons/mob/shoes_lefthand.dmi'
	righthand_file = 'modular_skyrat/modules/medical/icons/mob/shoes_righthand.dmi'
	inhand_icon_state = "galoshes_lava"

/datum/armor/shoes_galoshes/lava
	fire = 100
