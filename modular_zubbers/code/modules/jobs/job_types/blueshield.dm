/datum/job/blueshield
	title = JOB_BLUESHIELD
	rpg_title = "Guild Protectorate"
	description = "Protect the Heads of Staff and get your hands dirty so they can keep theirs clean."
	auto_deadmin_role_flags = DEADMIN_POSITION_SECURITY
	faction = FACTION_STATION
	total_positions = 1
	spawn_positions = 1
	supervisors = "All Command Staff and Central Command when applicable"
	minimal_player_age = 7
	exp_requirements = 2400
	exp_required_type = EXP_TYPE_CREW
	exp_required_type_department = EXP_TYPE_SECURITY
	exp_granted_type = EXP_TYPE_CREW
	config_tag = "BLUESHIELD"

	paycheck = PAYCHECK_COMMAND
	paycheck_department = ACCOUNT_CMD

	outfit = /datum/outfit/job/blueshield
	plasmaman_outfit = /datum/outfit/plasmaman/blueshield
	akula_outfit = /datum/outfit/akula
	display_order = JOB_DISPLAY_ORDER_BLUESHIELD
	bounty_types = CIV_JOB_SEC

	department_for_prefs = /datum/job_department/captain

	departments_list = list(
		/datum/job_department/command,
	)
	liver_traits = list(TRAIT_PRETENDER_ROYAL_METABOLISM)

	family_heirlooms = list(/obj/item/bedsheet/captain, /obj/item/clothing/head/beret/blueshield)

	mail_goodies = list(
		/obj/item/storage/fancy/cigarettes/cigars/havana = 10,
		/obj/item/stack/spacecash/c500 = 30,
		/obj/item/disk/nuclear/fake/obvious = 2,
		/obj/item/clothing/head/collectable/captain = 4,
		/obj/item/gun/energy/disabler/smoothbore = 5,
		/obj/item/restraints/legcuffs/bola/energy = 10,
	)

	job_flags = JOB_ANTAG_PROTECTED | STATION_JOB_FLAGS | HEAD_OF_STAFF_JOB_FLAGS
	banned_quirks = list(SEC_RESTRICTED_QUIRKS)
	banned_augments = list(SEC_RESTRICTED_AUGMENTS)
	is_hand_required = TRUE
	alt_titles = list(
		"Blueshield",
		"Command Bodyguard",
		"Executive Protection Agent",
		"Command Security Specialist",
		"Command Protection Officer",
		"Henchman",
	)

	tgui_icon = FA_ICON_SHIELD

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
	suit_store = null //Originally blueshield gun, replaced it with choice for SAYA armblades or revolver
	backpack_contents = list(/obj/item/choice_beacon/blueshield/saya)
	accessory = /obj/item/clothing/accessory/bubber/acc_medal/neckpin/centcom

	id_trim = /datum/id_trim/job/blueshield

/datum/outfit/plasmaman/blueshield
	name = "Blueshield Plasmaman"

	head = /obj/item/clothing/head/helmet/space/plasmaman/blueshield
	uniform = /obj/item/clothing/under/plasmaman/blueshield

/obj/item/modular_computer/pda/crew/blueshield
	name = "blueshield PDA"
	icon_state = "/obj/item/modular_computer/pda/blueshield"
	greyscale_colors = "#2B356D#1E1E1E"
	inserted_item = /obj/item/pen/red/security
	starting_programs = list(
		/datum/computer_file/program/records/security,
		/datum/computer_file/program/crew_manifest,
		/datum/computer_file/program/robocontrol,
		/datum/computer_file/program/radar/lifeline,
		/datum/computer_file/program/faxbond,
	)

// SAYA ARMBLADES BEGIN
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

// SAYA ARMBLADES END
