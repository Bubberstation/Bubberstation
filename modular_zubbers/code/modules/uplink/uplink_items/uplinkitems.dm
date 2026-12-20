/obj/item/storage/box/syndibunny
	name = "Syndicate bunny assassin outfit"
	desc = "A box containing a high tech specialized syndicate... bunny suit?"
	icon_state = "syndiebox"

/obj/item/storage/box/syndibunny/PopulateContents()
	generate_items_inside(list(
		/obj/item/clothing/head/playbunnyears/syndicate = 1,
		/obj/item/clothing/under/syndicate/syndibunny = 1,
		/obj/item/clothing/suit/jacket/tailcoat/syndicate = 1,
		/obj/item/clothing/neck/tie/bunnytie/syndicate = 1,
		/obj/item/clothing/shoes/fancy_heels/syndi = 1,
		/obj/item/clothing/gloves/combat/white = 1,
	), src)

/obj/item/clothing/head/henchmen_hat/traitor
	name = "armored henchmen cap"
	desc = "Alright boss.. I'll handle it. It seems to be armored."
	icon_state = "/obj/item/clothing/head/henchmen_hat/traitor"
	armor_type = /datum/armor/suit_armor
	greyscale_colors = "#240d0d"

/obj/item/clothing/suit/jacket/henchmen_coat/traitor
	name = "armored henchmen coat"
	desc = "Alright boss.. I'll handle it. It seems to be armored."
	icon_state = "/obj/item/clothing/suit/jacket/henchmen_coat/traitor"
	armor_type = /datum/armor/suit_armor
	greyscale_colors = "#240d0d"

/obj/item/storage/box/syndicate/henchmen_traitor_outfit
	name = "henchmen outfit box"

/obj/item/storage/box/syndicate/henchmen_traitor_outfit/PopulateContents()
	var/static/items_inside = list(
		/obj/item/clothing/head/henchmen_hat/traitor = 1,
		/obj/item/clothing/suit/jacket/henchmen_coat/traitor = 1,
		/obj/item/clothing/under/color/black = 1,
		/obj/item/clothing/gloves/color/light_brown = 1,
		/obj/item/clothing/shoes/laceup = 1,
		/obj/item/switchblade = 1,
	)
	generate_items_inside(items_inside,src)

/obj/item/storage/backpack/duffelbag/henchmen_traitor_outfits
/obj/item/storage/backpack/duffelbag/henchmen_traitor_outfits/PopulateContents()
	var/static/items_inside = list(
		/obj/item/storage/box/syndicate/henchmen_traitor_outfit = 5,
	)
	generate_items_inside(items_inside,src)

/obj/item/storage/box/syndie_kit/sleepytime
/obj/item/storage/box/syndie_kit/sleepytime/PopulateContents()
	new /obj/item/clothing/under/syndicate/bloodred/sleepytime(src)
	new /obj/item/reagent_containers/cup/glass/mug/coco(src)
	new /obj/item/toy/plush/carpplushie(src)
	new /obj/item/bedsheet/syndie(src)

/obj/item/storage/box/syndie_kit/imp_hard_spear
	name = "hardlight spear implant box"
	desc = "Remember your promise."

/obj/item/storage/box/syndie_kit/imp_hard_spear/PopulateContents()
	new /obj/item/implanter/hard_spear(src)

/obj/item/storage/box/syndie_kit/imp_hard_spear/bundle
	name = "hardlight spear implant bundle"

/obj/item/storage/box/syndie_kit/imp_hard_spear/bundle/PopulateContents()
	for(var/i in 1 to 5)
		new /obj/item/implanter/hard_spear(src)

/obj/item/storage/box/syndie_kit/imp_hard_spear/max
	name = "commanding hardlight spear implant box"

/obj/item/storage/box/syndie_kit/imp_hard_spear/max/PopulateContents()
	new /obj/item/implanter/hard_spear/max(src)
