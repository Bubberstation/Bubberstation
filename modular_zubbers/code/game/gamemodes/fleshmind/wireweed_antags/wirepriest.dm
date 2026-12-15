
/datum/job/wire_priest
	title = ROLE_WIRE_PRIEST

/datum/antagonist/wire_corrupted/wire_priest
	name = "\improper Wire Priest"
	pref_flag = ROLE_WIRE_PRIEST

	show_to_ghosts = TRUE
	ui_name = "AntagInfoWirePriest"
	suicide_cry = "FOR THE FLESHMIND!!"
	var/datum/outfit/outfit = /datum/outfit/wire_priest

/datum/antagonist/wire_corrupted/wire_priest/get_preview_icon()
	var/datum/universal_icon/icon = uni_icon('modular_zubbers/icons/fleshmind/fleshmind_machines.dmi', "core")
	icon.scale(ANTAGONIST_PREVIEW_ICON_SIZE, ANTAGONIST_PREVIEW_ICON_SIZE)
	return icon

/datum/antagonist/wire_corrupted/wire_priest/on_gain_physical_state()
	. = ..()
	equip_wire_priest()

/datum/antagonist/wire_corrupted/wire_priest/proc/equip_wire_priest()
	var/mob/living/carbon/human/priest = owner.current
	if(!istype(priest))
		return
	priest.dna.species.give_important_for_life(priest)
	priest.equipOutfit(outfit)

// OUTFIT
/datum/outfit/wire_priest
	name = "Wire Priest"

	uniform = /obj/item/clothing/under/rank/rnd/roboticist
	belt = /obj/item/storage/belt/utility/full
	suit = /obj/item/clothing/suit/hooded/techpriest/fleshmind
	gloves = /obj/item/clothing/gloves/color/black
	shoes = /obj/item/clothing/shoes/laceup
	l_hand = /obj/item/wire_priest_staff
