/datum/outfit/job/blueshield
	suit_store = null //Removes blueshield gun and replaces it with choice for SAYA armblades
	backpack_contents = list(/obj/item/choice_beacon/blueshield/saya)


/obj/item/storage/box/shield_blades
	name = "S.A.Y.A. Arm Defense System Cyberset"
	desc = "A box with essentials for S.A.Y.A. Arm Defense System. Blades that serve protection purposes, while being harder to swing and dealing less wounds to the target."
	icon_state = "cyber_implants"

/obj/item/storage/box/shield_blades/PopulateContents()
	new /obj/item/autosurgeon/saya_armblade/r(src)
	new /obj/item/autosurgeon/saya_armblade/l(src)

/obj/item/choice_beacon/blueshield/saya
	name = "blueshield equipment beacon"
	desc = "A single use beacon to deliver equipment of your choice. Please only call this in your office."
	company_source = "Sol Security Solution"
	company_message = span_bold("Supply pod incoming, please stand by.")

/obj/item/choice_beacon/blueshield/saya/generate_display_names()
	var/static/list/selectable_gun_types = list(
		"X-02 energy Revolver" = /obj/item/gun/energy/e_gun/blueshield,
		"S.A.Y.A. shield armblades" = /obj/item/storage/box/shield_blades
		)

	return selectable_gun_types
