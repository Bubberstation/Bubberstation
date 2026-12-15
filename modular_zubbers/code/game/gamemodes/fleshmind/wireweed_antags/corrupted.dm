/datum/antagonist/wire_corrupted
	name = "\improper Wire Corrupted"
	antagpanel_category = ANTAG_GROUP_WIREWEED

	show_in_antagpanel = TRUE
	antagpanel_category = "Wire Corrupted"
	show_name_in_check_antagonists = TRUE
	show_to_ghosts = TRUE
	ui_name = "AntagInfoWireCorrupted"
	suicide_cry = "FOR THE FLESHMIND!!"
	var/datum/fleshmind_controller/brain_jack
	var/initial_pass_flags

/datum/antagonist/wire_corrupted/apply_innate_effects(mob/living/mob_override)
	. = ..()
	if(isliving(owner.current))
		on_gain_physical_state()

/datum/antagonist/wire_corrupted/remove_innate_effects(mob/living/mob_override)
	. = ..()
	if(!isnull(initial_pass_flags))
		owner?.current.pass_flags = initial_pass_flags

/datum/antagonist/wire_corrupted/proc/on_gain_physical_state()
	initial_pass_flags = owner.current.pass_flags
	owner.current.pass_flags = owner.current.pass_flags | PASSBLOB
	owner.current.AddComponent(/datum/component/human_corruption, brain_jack)

/datum/antagonist/wire_corrupted/on_removal()
	. = ..()
	brain_jack = null
