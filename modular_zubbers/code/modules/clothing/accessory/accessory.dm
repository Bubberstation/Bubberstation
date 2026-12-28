/obj/item/clothing/accessory/pocketwatch
	name = "pocket watch"
	desc = "A fancy gold pocket watch, inspired by the popular Uair brand of Carota. Open me, you fool. Open the light and summon me and receive my majesty."
	icon = 'modular_skyrat/master_files/icons/donator/obj/custom.dmi'
	worn_icon = 'modular_skyrat/master_files/icons/donator/mob/clothing/custom_w.dmi'
	lefthand_file = 'modular_skyrat/master_files/icons/donator/mob/inhands/donator_left.dmi'
	righthand_file = 'modular_skyrat/master_files/icons/donator/mob/inhands/donator_right.dmi'
	worn_icon_state = "pocketwatch"
	icon_state = "pocketwatch"
	inhand_icon_state = "pocketwatch"
	var/list/spans = list("velvet")
	actions_types = list(/datum/action/item_action/hypno_whisper)

//TODO: make a component for all that various hypno stuff instead of adding it to items individually
/obj/item/clothing/accessory/pocketwatch/ui_action_click(mob/living/user, action)
	if(!isliving(user) || !can_use(user))
		return
	var/message = input(user, "Speak with a hypnotic whisper", "Whisper")
	if(QDELETED(src) || QDELETED(user) || !message || !user.can_speak())
		return
	user.whisper(message, spans = spans)


/obj/item/clothing/accessory/pocketwatch/examine(mob/user)
	. = ..()
	. += span_info("The current CST (local) time is: [round_timestamp()].")
	. += span_info("The current TCT (galactic) time is: [time2text(world.realtime, "hh:mm:ss")].")

/obj/item/storage/backpack/kanken //Donor item for LT3
	name = "kånken backpack"
	desc = "Classic Swedish design in hard-wearing vinylon fabric with a zip that opens the entire main compartment. Featuring a small front pocket, simple shoulder straps and handles at the top, it's made for a lifetime of use."
	icon = 'modular_skyrat/modules/deforest_medical_items/icons/storage.dmi'
	lefthand_file = 'modular_skyrat/modules/deforest_medical_items/icons/inhands/cases_lefthand.dmi'
	righthand_file = 'modular_skyrat/modules/deforest_medical_items/icons/inhands/cases_righthand.dmi'
	worn_icon = 'modular_skyrat/modules/deforest_medical_items/icons/worn/worn.dmi'
	worn_icon_teshari = 'modular_skyrat/modules/deforest_medical_items/icons/worn/worn_teshari.dmi'
	icon_state = "technician"
	inhand_icon_state = "technician"

/obj/item/clothing/accessory/fake/medal
	name = "plastic medal"
	desc = "Yeah nice try buddy. They won't record this one. Especially since it reads 'youre winnar!!'. Alt-Click to reskin!"

/obj/item/clothing/accessory/fake/medal/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/reskinable_item, /datum/atom_skin/medal)

/datum/atom_skin/medal
	abstract_type = /datum/atom_skin/medal

/datum/atom_skin/medal/bronze
	preview_name = "Bronze"
	new_icon_state = "bronze"

/datum/atom_skin/medal/bronze_heart
	preview_name = "Bronze Heart"
	new_icon_state = "bronze_heart"

/datum/atom_skin/medal/silver
	preview_name = "Silver"
	new_icon_state = "silver"

/datum/atom_skin/medal/gold
	preview_name = "Gold"
	new_icon_state = "gold"

/datum/atom_skin/medal/plasma
	preview_name = "Plasma"
	new_icon_state = "plasma"

/datum/atom_skin/medal/cargo
	preview_name = "Cargo"
	new_icon_state = "cargo"

/datum/atom_skin/medal/paperwork
	preview_name = "Paperwork"
	new_icon_state = "medal_paperwork"

/datum/atom_skin/medal/medical_second_class
	preview_name = "Medical Second Class"
	new_icon_state = "med_medal"

/datum/atom_skin/medal/medical_first_class
	preview_name = "Medical First Class"
	new_icon_state = "med_medal2"

/datum/atom_skin/medal/atmosian
	preview_name = "Atmosian"
	new_icon_state = "elderatmosian"

/datum/atom_skin/medal/emergency_general
	preview_name = "Emergency Service - General"
	new_icon_state = "emergencyservices"

/datum/atom_skin/medal/emergency_engineering
	preview_name = "Emergency Service - Engineering"
	new_icon_state = "emergencyservices_engi"

/datum/atom_skin/medal/emergency_medical
	preview_name = "Emergency Service - Medical"
	new_icon_state = "emergencyservices_med"

// Pride Pin Over-ride
/obj/item/clothing/accessory/pride
	icon = 'modular_skyrat/master_files/icons/obj/clothing/accessories.dmi'
	worn_icon = 'modular_skyrat/master_files/icons/mob/clothing/accessories.dmi'

/obj/item/clothing/accessory/pride/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/reskinable_item, /datum/atom_skin/pride)

/datum/atom_skin/pride
	abstract_type = /datum/atom_skin/pride

/datum/atom_skin/pride/rainbow
	preview_name = "Rainbow Pride"
	new_icon_state = "pride"

/datum/atom_skin/pride/bisexual
	preview_name = "Bisexual Pride"
	new_icon_state = "pride_bi"

/datum/atom_skin/pride/pansexual
	preview_name = "Pansexual Pride"
	new_icon_state = "pride_pan"

/datum/atom_skin/pride/asexual
	preview_name = "Asexual Pride"
	new_icon_state = "pride_ace"

/datum/atom_skin/pride/nonbinary
	preview_name = "Non-binary Pride"
	new_icon_state = "pride_enby"

/datum/atom_skin/pride/transgender
	preview_name = "Transgender Pride"
	new_icon_state = "pride_trans"

/datum/atom_skin/pride/intersex
	preview_name = "Intersex Pride"
	new_icon_state = "pride_intersex"

/datum/atom_skin/pride/lesbian
	preview_name = "Lesbian Pride"
	new_icon_state = "pride_lesbian"

/datum/atom_skin/pride/mlm
	preview_name = "Man-Loving-Man / Gay Pride"
	new_icon_state = "pride_mlm"

/datum/atom_skin/pride/genderfluid
	preview_name = "Genderfluid Pride"
	new_icon_state = "pride_genderfluid"

/datum/atom_skin/pride/genderqueer
	preview_name = "Genderqueer Pride"
	new_icon_state = "pride_genderqueer"

/datum/atom_skin/pride/aromantic
	preview_name = "Aromantic Pride"
	new_icon_state = "pride_aromantic"

// Dogtags
/obj/item/clothing/accessory/dogtags
	name = "Dogtags"
	desc = "Two small metal tags, connected with a thin piece of chain that hold important health information. And everything needed for a tombstone..."
	icon = 'modular_zubbers/icons/obj/clothing/accessories.dmi'
	worn_icon = 'modular_zubbers/icons/mob/clothing/accessories.dmi'
	icon_state = "dogtags"
	w_class = WEIGHT_CLASS_TINY
	resistance_flags = FIRE_PROOF // its metal, and funny to leave behind when you dust.
	attachment_slot = NONE
	above_suit = TRUE

/// This list is for Protean Match tags, and stores how many tags are waiting to be matched.
GLOBAL_LIST_EMPTY_TYPED(protean_match_tag_pool, /obj/item/clothing/accessory/dogtags/protean_match)
/// This list is for Protean Match tags, and stores every tag that's currently assigned to someone. Intended to be used to prevent one person having multiple tags.
GLOBAL_LIST_EMPTY_TYPED(all_assigned_protean_match_tags, /obj/item/clothing/accessory/dogtags/protean_match)

// The tag pool, contains either unmatched Wearers or unmatched Proteans, waiting for the opposite type to join and match them.
// It should never ever ever contain both, since if the second type tries to join the list it'll just get paired.
// So if we need to differentiate between if there's Proteans or Wearers in the pool, we just check the first entry.
#define POOL GLOB.protean_match_tag_pool
#define ASSIGNED_TAGS GLOB.all_assigned_protean_match_tags
#define UNASSIGNED "0"
#define IN_POOL "1"
#define MATCHED "2"

/obj/item/clothing/accessory/dogtags/protean_match
	name = "\improper Protean Match tag"
	desc = "A small tag from NT's Protean Match program, which pairs Protean crew with interested wearers."
	worn_icon = null // People shouldn't have to abandon 5 pixels of swag and aura to wear this
	custom_premium_price = PAYCHECK_CREW * 0.4
	/// Name of the person assigned to the tag
	var/assignee_name
	/// the "true" name of the assignee, source.mind.name, used to keep one person from putting a bunch of their own tags in the pool.
	var/assignee_truename
	/// Is the person assigned to the tag a protean? TRUE if yes
	var/assignee_protean
	/// What step of the matching journey
	var/match_progress = UNASSIGNED
	var/datum/weakref/paired_tag_weakref

///This is how a person can assign a tag to themself, or switch if they're in the candidate pool
/obj/item/clothing/accessory/dogtags/protean_match/attack_self(mob/user)
	switch(match_progress)
		if(UNASSIGNED)
			assign(user)
			// match_progress and sounds are set within assign()
		if(IN_POOL)
			to_chat(user, "You press the button on the tag, removing it from the Protean Match candidate pool and unclaiming it.")
			playsound(src, "modular_skyrat/modules/emotes/sound/emotes/synth_no.ogg", 20, FALSE)
			balloon_alert(user, "tag unassigned")

			unassign()
			return
		if(MATCHED)
			var/obj/item/clothing/accessory/dogtags/protean_match/paired_tag = paired_tag_weakref?.resolve()
			var/safety = (tgui_alert(user, "You are currently matched with [paired_tag?.assignee_name]. Are you sure you want to unclaim your tag? This will unassign both tags.", "Unclaim tag?", list("Unclaim", "Cancel")))
			if(safety == "Cancel" || !in_range(src, user))
				return
			to_chat(user, "You press the button on the tag, unmatching with [paired_tag?.assignee_name] and exiting the Protean Match candidate pool.")
			playsound(src, "modular_skyrat/modules/emotes/sound/emotes/synth_no.ogg", 20, FALSE)
			balloon_alert(user, "unmatched tag")

			paired_tag.unassign("matched tag deactivated")
			unassign()
			return

/obj/item/clothing/accessory/dogtags/protean_match/click_alt(mob/user)
	if(length(POOL) ? (assignee_protean == POOL[1].assignee_protean) : TRUE)
		playsound(src, "sound/machines/buzz/buzz-sigh.ogg", 20, FALSE)
		balloon_alert(user, "no other valid matches in pool")
		return
	if(match_progress == MATCHED)
		var/obj/item/clothing/accessory/dogtags/protean_match/paired_tag = paired_tag_weakref?.resolve()
		var/safety = (tgui_alert(user, "You are currently matched with [paired_tag?.assignee_name]. Are you sure you want to attempt to match with someone else in the pool? This will unassign the other user's tag.", "Re-match tag?", list("Re-match", "Cancel")))
		if(safety == "Cancel" || !in_range(src, user))
			return
		unassign()
		assign(user) //This comes before the paired tag is unassigned so that it doesn't consider the existing pairing as a valid candidate
		paired_tag.unassign("matched tag deactivated")

/obj/item/clothing/accessory/dogtags/protean_match/Destroy()
	POOL -= src
	ASSIGNED_TAGS -= src
	if(match_progress == MATCHED)
		var/obj/item/clothing/accessory/dogtags/protean_match/paired_tag = paired_tag_weakref?.resolve()
		paired_tag.unassign("paired tag destroyed")
	return ..()

///Filters out crew that can't wear Proteans or shouldn't have them.
/obj/item/clothing/accessory/dogtags/protean_match/proc/assign(mob/source)
	. = TRUE
	/// If this ends up not being null, the assignment fails and returns the reason
	var/ineligibility_reason = null
	var/mob/living/user
	var/obj/item/card/id/user_id
	var/user_id_name

	///Runs through a bunch of reasons why you shouldn't get to be in the pool. If it finds one it sets the ineligibility_reason to a string, which makes the assignment fail
	if(isliving(source))
		user = source
		user_id = user.get_idcard(TRUE)
		user_id_name = user_id?.get_displayed_name()
		var/turf/station_check = get_turf(user)

		for(var/obj/item/clothing/accessory/dogtags/protean_match/tag as anything in ASSIGNED_TAGS)
			if(user_id_name == tag.assignee_name)
				ineligibility_reason = "existing tag has that name"
				break
			if(source.mind.name == tag.assignee_truename) //Checks the user's "true name" to prevent trolling with multiple cardboard IDs
				ineligibility_reason = "one per person, please"
				break
		if(isnull(user_id))
			ineligibility_reason = "no ID found"
		else if(!station_check || !is_station_level(station_check.z))
			ineligibility_reason = "not on station Z-level"
		else if(user.has_quirk(/datum/quirk/equipping/entombed))
			ineligibility_reason = "MOD entombed"
		else if(iscarbon(user))
			var/mob/living/carbon/carbon_user = user
			if(carbon_user.dna.species.id == SPECIES_SNAIL)
				ineligibility_reason = "snailperson"
	else
		ineligibility_reason = "invalid being"

	if(ineligibility_reason)
		playsound(src, "sound/machines/buzz/buzz-sigh.ogg", 20, FALSE)
		balloon_alert(source, "ineligible: [ineligibility_reason]")
		return

///From here, we assign a name and species to the tag, and try to match it. If it fails, adds it to the pool.
	assignee_name = user_id_name
	assignee_truename = source.mind.name
	assignee_protean = isprotean(source)
	ASSIGNED_TAGS += src
	name += " - [assignee_name] ([assignee_protean ? "Protean" : "Wearer"])"
	update_static_data_for_all_viewers()
//If you aren't the same as the other people in the pool, you get matched with one of them
	if(length(POOL))
		if(assignee_protean != POOL[1].assignee_protean)
			var/obj/item/clothing/accessory/dogtags/protean_match/matched_wearer_tag = pick(POOL)
			matched_wearer_tag.handle_match(src) //Makes the match's tag ping
			handle_match(matched_wearer_tag) //Makes our tag ping
			return
	// This should only run if the code block above fails
	POOL += src
	match_progress = IN_POOL
	say("No match found, added to candidate pool! There are [(length(POOL) - 1) ? "[length(POOL) - 1]" : "no" ] other [assignee_protean ? "Proteans" : "Wearers"] in the pool.")

///Handles the logistics of matching tags. Done by both sets of tags.
/obj/item/clothing/accessory/dogtags/protean_match/proc/handle_match(obj/item/clothing/accessory/dogtags/protean_match/other_tag)
	match_progress = MATCHED
	POOL -= src
	playsound(src, "modular_skyrat/modules/emotes/sound/emotes/synth_yes.ogg", 20, FALSE)
	say("Matched with [(other_tag.assignee_protean == TRUE) ? "Protean" : "Wearer"]: [other_tag.assignee_name]!")
	paired_tag_weakref = other_tag.create_weakref()

/// Used both when unmatching with a person and when leaving the match pool.
/obj/item/clothing/accessory/dogtags/protean_match/proc/unassign(unmatch_reason)
	match_progress = UNASSIGNED
	POOL -= src
	ASSIGNED_TAGS -= src
	assignee_name = null
	assignee_truename = null
	assignee_protean = null
	name = initial(name)
	paired_tag_weakref = null
	update_static_data_for_all_viewers()
	if(unmatch_reason)
		say("You have been unmatched. Reason: [unmatch_reason].")

/obj/item/clothing/accessory/dogtags/protean_match/examine(mob/user)
	. = ..()
	if(!(in_range(user, src)))
		return
	if(assignee_name)
		. += span_notice("This set is assigned to [assignee_name], a [assignee_protean ? "Protean" : "Wearer"].")
	switch(match_progress)
		if(UNASSIGNED)
			. += span_notice("You can join the program by using it in-hand.")
		if(IN_POOL)
			. += span_notice("It's currently in the candidate pool, alongside [length(POOL) - 1] others. Leave the pool by using it in-hand.")
		if(MATCHED)
			var/obj/item/clothing/accessory/dogtags/protean_match/paired_tag = paired_tag_weakref?.resolve()
			. += span_notice("It's currently matched with [paired_tag.assignee_name], and can be unmatched by using it in-hand. To match with a different person in the queue, alt-click.")

#undef POOL
#undef ASSIGNED_TAGS
#undef UNASSIGNED
#undef IN_POOL
#undef MATCHED

/*
Greyscaled Medals

Highly modular and customizable spriteset.
Just a note - the .jsons will NOT agree with having different amounts of components per icon.
Use the 'blank' icon to keep the medals all sorted in their correct file,
even if they have different numbers of components.

Potential future ideas:
- Tie to job hours
- Unlock in Loadout when a requirement is met (i.e. job hours, as above)
- Department medals (adding to TG's existing medal lockboxes)
*/

/*
// AWARDABLE MEDALS
// These can be pinned onto others to 'award' them, appearing in the round-end screen
*/
/obj/item/clothing/accessory/medal/bubber
	name = "medal of robustness"
	desc = "A medal dedicated to those who display robustness in many fields."
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/medal/bubber"
	post_init_icon_state = "medal_robust"
	greyscale_config = /datum/greyscale_config/medals/syndicate
	greyscale_config_worn = /datum/greyscale_config/medals/syndicate/worn
	greyscale_colors = "#ffff66#990000#ffff66#990000#ffffff"
	minimize_when_attached = TRUE
	attachment_slot = NONE
	flags_1 = IS_PLAYER_COLORABLE_1

// DS-2/Syndicate Medals
/obj/item/clothing/accessory/medal/bubber/syndicate
	name = "syndicate medal of robustness"
	desc = "A medal dedicated to true syndicate agents for robustness in many fields."
	icon_state = "/obj/item/clothing/accessory/medal/bubber/syndicate"
	post_init_icon_state = "medal_robust"

/obj/item/clothing/accessory/medal/bubber/syndicate/espionage
	name = "syndicate medal of espionage"
	desc = "A medal dedicated to those who have proven themselves capable at covert operations."
	icon_state = "/obj/item/clothing/accessory/medal/bubber/syndicate/espionage"
	post_init_icon_state = "medal_espi"

/obj/item/clothing/accessory/medal/bubber/syndicate/interrogation
	name = "syndicate medal of interrogation"
	desc = "A medal dedicated to those who have proven themselves capable at interrogating even the most resilient members of an enemy corporation."
	icon_state = "/obj/item/clothing/accessory/medal/bubber/syndicate/interrogation"
	post_init_icon_state = "medal_inter"

/obj/item/clothing/accessory/medal/bubber/syndicate/intelligence
	name = "syndicate medal of intelligence"
	desc = "A medal dedicated to agents of particular talent at both gathering information on competetors (in ways both subtle and overt) and protecting \
	their own employers' confidentiality."
	icon_state = "/obj/item/clothing/accessory/medal/bubber/syndicate/intelligence"
	post_init_icon_state = "medal_intel"

/obj/item/clothing/accessory/medal/bubber/syndicate/diligence
	name = "syndicate medal of diligence"
	desc = "A medal dedicated to a rarer agent, one who doesn't rush in; this is for agents who, through patient observation and strategizing, seize the \
	perfect moment to act. Like our emblematic snake, they wait to strike until the enemy shows their throat, and deliver the perfect killing blow."
	icon_state = "/obj/item/clothing/accessory/medal/bubber/syndicate/diligence"
	post_init_icon_state = "medal_dili"

/obj/item/clothing/accessory/medal/bubber/syndicate/communications
	name = "syndicate medal of communication"
	desc = "A medal dedicated to those whom have proven themselves as capable counter-communications specialists."
	icon_state = "/obj/item/clothing/accessory/medal/bubber/syndicate/communications"
	post_init_icon_state = "medal_comms"

/*
// ACCESSORY MEDALS
// These ones are purely cosmetic attachments
*/

/obj/item/clothing/accessory/bubber/acc_medal
	name = "circle medal"
	desc = "You shouldn't have this, make a bug report!"
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal"
	post_init_icon_state = "medal_alt"
	greyscale_config = /datum/greyscale_config/medals/circle
	greyscale_config_worn = /datum/greyscale_config/medals/circle/worn
	greyscale_colors = "#9900cc#ffffff#9900cc#ff99ff#ffffff"
	minimize_when_attached = TRUE
	attachment_slot = NONE
	flags_1 = IS_PLAYER_COLORABLE_1

/*
// Circle Medals
// The default acc_medal is already the 'alt_circle' and defines our configs
*/
/obj/item/clothing/accessory/bubber/acc_medal/circle
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/circle"
	post_init_icon_state = "medal"

/obj/item/clothing/accessory/bubber/acc_medal/circle/bar_ribbon
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/circle/bar_ribbon"
	post_init_icon_state = "medal_bar_ribbon"

/obj/item/clothing/accessory/bubber/acc_medal/circle/hollow
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/circle/hollow"
	post_init_icon_state = "medal_hollow"

/obj/item/clothing/accessory/bubber/acc_medal/circle/hollow/bar_ribbon
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/circle/hollow/bar_ribbon"
	post_init_icon_state = "medal_hollow_bar_ribbon"

/*
// Shield Medals
*/
/obj/item/clothing/accessory/bubber/acc_medal/shield
	name = "shield medal"
	desc = "A regular everyday medal."
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/shield"
	post_init_icon_state = "medal"
	greyscale_config = /datum/greyscale_config/medals/shield
	greyscale_config_worn = /datum/greyscale_config/medals/shield/worn

/obj/item/clothing/accessory/bubber/acc_medal/shield/bar_ribbon
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/shield/bar_ribbon"
	post_init_icon_state = "medal_bar_ribbon"

/obj/item/clothing/accessory/bubber/acc_medal/shield/hollow
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/shield/hollow"
	post_init_icon_state = "medal_hollow"

/*
// Bar Medals
*/
/obj/item/clothing/accessory/bubber/acc_medal/bar
	name = "bar medal"
	desc = "A regular everyday medal."
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/bar"
	post_init_icon_state = "medal"
	greyscale_config = /datum/greyscale_config/medals/bar
	greyscale_config_worn = /datum/greyscale_config/medals/bar/worn

/obj/item/clothing/accessory/bubber/acc_medal/bar/bar_ribbon
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/bar/bar_ribbon"
	post_init_icon_state = "medal_bar_ribbon"

/obj/item/clothing/accessory/bubber/acc_medal/bar/hollow
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/bar/hollow"
	post_init_icon_state = "medal_hollow"

/*
// Heart Medals
*/
/obj/item/clothing/accessory/bubber/acc_medal/heart
	name = "heart medal"
	desc = "A regular everyday medal."
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/heart"
	post_init_icon_state = "medal"
	greyscale_config = /datum/greyscale_config/medals/heart
	greyscale_config_worn = /datum/greyscale_config/medals/heart/worn

/obj/item/clothing/accessory/bubber/acc_medal/heart/bar_ribbon
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/heart/bar_ribbon"
	post_init_icon_state = "medal_bar_ribbon"

/obj/item/clothing/accessory/bubber/acc_medal/heart/special
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/heart/special"
	post_init_icon_state = "medal_special"

/obj/item/clothing/accessory/bubber/acc_medal/heart/special/bar_ribbon
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/heart/special/bar_ribbon"
	post_init_icon_state = "medal_special_bar_ribbon"

/*
// Crown Medals
*/
/obj/item/clothing/accessory/bubber/acc_medal/crown
	name = "crown medal"
	desc = "A regular everyday medal."
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/crown"
	post_init_icon_state = "medal"
	greyscale_config = /datum/greyscale_config/medals/crown
	greyscale_config_worn = /datum/greyscale_config/medals/crown/worn

/obj/item/clothing/accessory/bubber/acc_medal/crown/bar_ribbon
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/crown/bar_ribbon"
	post_init_icon_state = "medal_bar_ribbon"

/obj/item/clothing/accessory/bubber/acc_medal/crown/hollow
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/crown/hollow"
	post_init_icon_state = "medal_hollow"

/obj/item/clothing/accessory/bubber/acc_medal/crown/hollow/bar_ribbon
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/crown/hollow/bar_ribbon"
	post_init_icon_state = "medal_hollow_bar_ribbon"

/*
// Special Medals
*/
/obj/item/clothing/accessory/bubber/acc_medal/glowcrystal
	name = "glowcrystal necklace"
	desc = "A glowing rock strung from a necklace, a token of gratitude similar to a medal."
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/glowcrystal"
	post_init_icon_state = "necklace_crystal"
	greyscale_config = /datum/greyscale_config/medals/glow
	greyscale_config_worn = /datum/greyscale_config/medals/glow/worn
	greyscale_colors = "#7effff"

/obj/item/clothing/accessory/bubber/acc_medal/glowcrystal/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/reskinable_item, /datum/atom_skin/glowcrystal)

/datum/atom_skin/glowcrystal
	abstract_type = /datum/atom_skin/glowcrystal

/datum/atom_skin/glowcrystal/crystal
	preview_name = "Crystal"
	new_icon_state = "necklace_crystal"

/datum/atom_skin/glowcrystal/bar
	preview_name = "Bar"
	new_icon_state = "necklace_bar"

/datum/atom_skin/glowcrystal/bar_hollow
	preview_name = "Hollow Bar"
	new_icon_state = "necklace_bar_hollow"

/datum/atom_skin/glowcrystal/diamond
	preview_name = "Diamond"
	new_icon_state = "necklace_diamond"

/datum/atom_skin/glowcrystal/diamond_hollow
	preview_name = "Hollow Diamond"
	new_icon_state = "necklace_diamond_hollow"

/datum/atom_skin/glowcrystal/shard
	preview_name = "Shard"
	new_icon_state = "necklace_shard"

/datum/atom_skin/glowcrystal/shard_hollow
	preview_name = "Hollow Shard"
	new_icon_state = "necklace_shard_hollow"

/datum/atom_skin/glowcrystal/triangle
	preview_name = "Triangle"
	new_icon_state = "necklace_triangle"

/datum/atom_skin/glowcrystal/triangle_hollow
	preview_name = "Hollow Triangle"
	new_icon_state = "necklace_triangle_hollow"

/datum/atom_skin/glowcrystal/circle
	preview_name = "Circle"
	new_icon_state = "necklace_circle"

/*
// Rank pins
*/
/obj/item/clothing/accessory/bubber/acc_medal/rankpin
	name = "rank pin"
	desc = "A pin used to display accomplishments, advancements, or otherwise earned recognition."
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/rankpin"
	post_init_icon_state = "star"
	greyscale_config = /datum/greyscale_config/medals/rank_pins
	greyscale_config_worn = /datum/greyscale_config/medals/rank_pins/worn
	greyscale_colors = "#FFFFFF"

/obj/item/clothing/accessory/bubber/acc_medal/rankpin/bar
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/rankpin/bar"
	post_init_icon_state = "bar"

/obj/item/clothing/accessory/bubber/acc_medal/rankpin/two_bar
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/rankpin/two_bar"
	post_init_icon_state = "two_bar"

/*
// Neckpins
*/
/obj/item/clothing/accessory/bubber/acc_medal/neckpin
	name = "\improper NT company neckpin"
	desc = "A pin specially dedicated to show loyalty to your company!"
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/neckpin"
	post_init_icon_state = "ntpin"
	greyscale_config = /datum/greyscale_config/medals/neckpins
	greyscale_config_worn = /datum/greyscale_config/medals/neckpins/worn
	greyscale_colors = "#FFFFFF#CCCED1"

/obj/item/clothing/accessory/bubber/acc_medal/neckpin/centcom
	name = "\improper Central Command neckpin"
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/neckpin/centcom"
	post_init_icon_state = "ccpin"

/obj/item/clothing/accessory/bubber/acc_medal/neckpin/galfed
	name = "\improper GalFed neckpin"
	desc = "A pin specially dedicated to show loyalty to your federation!"
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/neckpin/galfed"
	post_init_icon_state = "sfpin"

/obj/item/clothing/accessory/bubber/acc_medal/neckpin/galfed911
	name = "\improper GalFed 911 neckpin"
	desc = "A pin specially dedicated to show loyalty to your federation!"
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/neckpin/galfed911"
	post_init_icon_state = "911pin"

/obj/item/clothing/accessory/bubber/acc_medal/neckpin/galfed811
	name = "\improper GalFed 811 neckpin"
	desc = "A pin specially dedicated to show loyalty to your federation!"
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/neckpin/galfed811"
	post_init_icon_state = "811pin"

/obj/item/clothing/accessory/bubber/acc_medal/neckpin/syndicate
	name = "\improper Syndicate neckpin"
	desc = "A pin specially dedicated to show loyalty to the Syndicate!"
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/neckpin/syndicate"
	post_init_icon_state = "syndipin"
	greyscale_colors = "#262626#9c0000"

/obj/item/clothing/accessory/bubber/acc_medal/neckpin/interdyne
	name = "\improper Interdyne neckpin"
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/neckpin/interdyne"
	post_init_icon_state = "ippin"
	greyscale_colors = "#FFFFFF#3aba1e"

/obj/item/clothing/accessory/bubber/acc_medal/neckpin/porttarkon
	name = "\improper Port Tarkon neckpin"
	icon_state = "/obj/item/clothing/accessory/bubber/acc_medal/neckpin/porttarkon"
	post_init_icon_state = "ptpin"

/*
// Military Bar Ribbons
*/
/obj/item/clothing/accessory/bubber/military_ribbon
	name = "military ribbon"
	desc = "An average military ribbon"
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/bubber/military_ribbon"
	post_init_icon_state = "ribbon1"
	greyscale_config = /datum/greyscale_config/medals/military_ribbon
	greyscale_config_worn = /datum/greyscale_config/medals/military_ribbon/worn
	greyscale_colors = "#ff0000#04ff00#0008ff"
	minimize_when_attached = TRUE
	attachment_slot = NONE
	flags_1 = IS_PLAYER_COLORABLE_1

/obj/item/clothing/accessory/bubber/military_ribbon/two
	icon_state = "/obj/item/clothing/accessory/bubber/military_ribbon/two"
	post_init_icon_state = "ribbon2"

/obj/item/clothing/accessory/bubber/military_ribbon/three
	icon_state = "/obj/item/clothing/accessory/bubber/military_ribbon/three"
	post_init_icon_state = "ribbon3"

/*
// Ribbons
*/
/obj/item/clothing/accessory/bubber/ribbon
	name = "ribbon"
	desc = "A normal everyday ribbon."
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/bubber/ribbon"
	post_init_icon_state = "ribbon1"
	greyscale_config = /datum/greyscale_config/medals/color_ribbon
	greyscale_config_worn = /datum/greyscale_config/medals/color_ribbon/worn
	greyscale_colors = "#ffffff#664200#fff700"
	minimize_when_attached = TRUE
	attachment_slot = NONE
	flags_1 = IS_PLAYER_COLORABLE_1

/obj/item/clothing/accessory/bubber/ribbon/ribbon_slash
	icon_state = "/obj/item/clothing/accessory/bubber/ribbon/ribbon_slash"
	post_init_icon_state = "ribbon2"

/obj/item/clothing/accessory/bubber/ribbon/ribbon_arrup
	icon_state = "/obj/item/clothing/accessory/bubber/ribbon/ribbon_arrup"
	post_init_icon_state = "ribbon3"

/obj/item/clothing/accessory/bubber/ribbon/ribbon_line
	icon_state = "/obj/item/clothing/accessory/bubber/ribbon/ribbon_line"
	post_init_icon_state = "ribbon4"

/obj/item/clothing/accessory/bubber/ribbon/ribbon_dual
	icon_state = "/obj/item/clothing/accessory/bubber/ribbon/ribbon_dual"
	post_init_icon_state = "ribbon5"

/obj/item/clothing/accessory/bubber/ribbon/ribbon_flat
	icon_state = "/obj/item/clothing/accessory/bubber/ribbon/ribbon_flat"
	post_init_icon_state = "ribbon6"

/obj/item/clothing/accessory/bubber/ribbon/ribbon_twotone
	icon_state = "/obj/item/clothing/accessory/bubber/ribbon/ribbon_twotone"
	post_init_icon_state = "ribbon7"

/// GalFed Accessories
/obj/item/clothing/accessory/bubber/galfedribbon
	name = "\improper GalFed rank ribbon"
	desc = "An average military ribbon."
	icon = 'icons/map_icons/clothing/accessory.dmi'
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon"
	post_init_icon_state = "star_arr_ribbon_1"
	greyscale_colors = "#FFD700"
	greyscale_config = /datum/greyscale_config/galfedribbons
	greyscale_config_worn = /datum/greyscale_config/galfedribbons/worn
	minimize_when_attached = TRUE

/obj/item/clothing/accessory/bubber/galfedribbon/rank2
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank2"
	post_init_icon_state = "star_arr_ribbon_2"

/obj/item/clothing/accessory/bubber/galfedribbon/rank3
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank3"
	post_init_icon_state = "star_sw_ribbon_1"

/obj/item/clothing/accessory/bubber/galfedribbon/rank4
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank4"
	post_init_icon_state = "star_sw_ribbon_2"

/obj/item/clothing/accessory/bubber/galfedribbon/rank5
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank5"
	post_init_icon_state = "star_ribbon_1"

/obj/item/clothing/accessory/bubber/galfedribbon/rank6
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank6"
	post_init_icon_state = "star_ribbon_2"

/obj/item/clothing/accessory/bubber/galfedribbon/rank7
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank7"
	post_init_icon_state = "star_ribbon_3"

/obj/item/clothing/accessory/bubber/galfedribbon/rank8
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank8"
	post_init_icon_state = "arr_ribbon_1"

/obj/item/clothing/accessory/bubber/galfedribbon/rank9
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank8"
	post_init_icon_state = "arr_ribbon_2"

/obj/item/clothing/accessory/bubber/galfedribbon/rank10
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank9"
	post_init_icon_state = "arr_ribbon_3"

/obj/item/clothing/accessory/bubber/galfedribbon/rank11
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank10"
	post_init_icon_state = "sw_ribbon_1"

/obj/item/clothing/accessory/bubber/galfedribbon/rank12
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank11"
	post_init_icon_state = "sw_ribbon_2"

/obj/item/clothing/accessory/bubber/galfedribbon/rank13
	icon_state = "/obj/item/clothing/accessory/bubber/galfedribbon/rank12"
	post_init_icon_state = "sw_ribbon_3"

/obj/item/clothing/accessory/nova/acc_medal/neckpin/galfed/official
	name = "\improper GalFed Official neckpin"
	desc = "A special golden neckpin to show true loyalty to the Federation."
	greyscale_colors = "#ffff66#0099ff"

/obj/item/clothing/accessory/lone_skirt
	name = "recolourable clip-on skirt"
	desc = "Just a skirt! It has fasteners to clip onto your clothing."
	icon = 'icons/map_icons/clothing/under/dress.dmi'
	icon_state = "/obj/item/clothing/under/dress/skirt/skyrat/lone_skirt"
	post_init_icon_state = "lone_skirt"
	body_parts_covered = GROIN
	greyscale_config = /datum/greyscale_config/lone_skirt
	greyscale_config_worn = /datum/greyscale_config/lone_skirt/worn
	greyscale_colors = "#5f534a"
	flags_1 = IS_PLAYER_COLORABLE_1
	minimize_when_attached = TRUE
	attachment_slot = NONE

/obj/item/clothing/accessory/miniskirt
	name = "recolourable clip-on miniskirt"
	desc = "This skirt is quite small, even by skirt standards. It has fasteners to clip onto your clothing."
	icon = 'icons/map_icons/clothing/under/dress.dmi'
	icon_state = "/obj/item/clothing/under/dress/miniskirt"
	post_init_icon_state = "miniskirt"
	greyscale_colors = "#39393f#ffffff#ffffff"
	greyscale_config = /datum/greyscale_config/miniskirt
	greyscale_config_worn = /datum/greyscale_config/miniskirt_worn
	greyscale_config_worn_teshari = /datum/greyscale_config/miniskirt_worn/teshari
	flags_1 = IS_PLAYER_COLORABLE_1
	minimize_when_attached = FALSE
	attachment_slot = NONE
