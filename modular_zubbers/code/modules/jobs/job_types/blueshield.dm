/datum/outfit/job/blueshield
	name = "Blueshield"
	jobtype = /datum/job/blueshield
	uniform = /obj/item/clothing/under/rank/blueshield
	suit = /obj/item/clothing/suit/armor/vest/blueshield/jacket
	gloves = /obj/item/clothing/gloves/tackler/combat/insulated
	id = /obj/item/card/id/advanced/platinum
	shoes = /obj/item/clothing/shoes/jackboots
	ears = /obj/item/radio/headset/headset_bs/alt
	glasses = /obj/item/clothing/glasses/hud/security/sunglasses/guard/blueshield
	implants = list(/obj/item/implant/mindshield)
	backpack = /obj/item/storage/backpack/blueshield
	satchel = /obj/item/storage/backpack/satchel/blueshield
	duffelbag = /obj/item/storage/backpack/duffelbag/blueshield
	messenger = /obj/item/storage/backpack/messenger/blueshield
	head = /obj/item/clothing/head/beret/blueshield
	box = /obj/item/storage/box/survival/security
	belt = /obj/item/modular_computer/pda/crew/blueshield
	suit_store = null //Removes blueshield gun and replaces it with choice for SAYA armblades
	accessory = /obj/item/clothing/accessory/bubber/acc_medal/neckpin/centcom
	backpack_contents = list(/obj/item/choice_beacon/blueshield/saya)

	id_trim = /datum/id_trim/job/blueshield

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
