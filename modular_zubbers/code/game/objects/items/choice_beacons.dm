/obj/item/choice_beacon/bmd
	name = "Black market weapon beacon"
	desc = "Express orders for a limited time only! ."
	icon_state = "sb_delivery"
	inhand_icon_state = "sb_delivery"
	w_class = WEIGHT_CLASS_TINY

/obj/item/choice_beacon/bmd/generate_display_names()
	var/static/list/selectable_gun_types = list(
		"Sakhno SKS rifle" = /obj/item/gun/ballistic/rifle/sks,
		"Renoster shotgun" = /obj/item/gun/ballistic/shotgun/riot/sol/evil,
		"Makarov pistol" = /obj/item/gun/ballistic/automatic/pistol/contraband,
		"Cybersun S-120 laser carbine" = /obj/item/gun/energy/laser/cybersun/unrestricted,
	)

	return selectable_gun_types
