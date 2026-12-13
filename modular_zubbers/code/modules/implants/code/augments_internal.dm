#define HACKERMAN_DECK_TEMPERATURE_INCREASE 450
#define HACKERMAN_DECK_EMP_TEMPERATURE_INCREASE 2250

#define HACKING_FORENSICS_SUCCESS_MESSAGE "Damages reported by the internal diagnostics system suggest a digital attack by a wireless hacking implant."
//BRAIN IMPLANTS

/obj/item/organ/cyberimp/hackerman_deck
	name = "\improper Binyat wireless hacking system"
	desc = "A rare-to-find neural chip that allows its user to interface with nearby machinery \
		and effect it in (usually) beneficial ways. Due to the rudimentary connection, fine manipulation \
		isn't possible, however the deck will drop a payload into the target's systems that will attempt \
		hacking for you. Due to their complexity, the system does not appear to work on cyborgs."
	icon = 'modular_zubbers/icons/obj/implants/implants.dmi'
	icon_state = "hackerman"
	slot = ORGAN_SLOT_BRAIN_CNS
	zone = BODY_ZONE_HEAD
	actions_types = list(/datum/action/cooldown/spell/pointed/hackerman_deck)
	w_class = WEIGHT_CLASS_SMALL
	aug_icon = 'modular_zubbers/icons/obj/implants/implants_onmob.dmi'
	aug_overlay = "hackerman"
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT * 5, /datum/material/silver = SHEET_MATERIAL_AMOUNT * 3, /datum/material/glass = SHEET_MATERIAL_AMOUNT * 2, /datum/material/gold = SHEET_MATERIAL_AMOUNT * 2)

/datum/action/cooldown/spell/pointed/hackerman_deck
	name = "Activate Ranged Hacking"
	desc = "Click on any machine, excepting cyborgs, to hack them. Has a short range, only two tiles."
	active_msg = "You warm up your Binyat deck, there's an idle buzzing at the back of your mind as it awaits a target."
	deactive_msg = "Your hacking deck makes an almost disappointed sounding buzz at the back of your mind as it powers down."
	button_icon = 'modular_zubbers/icons/obj/implants/implants.dmi'
	button_icon_state = "hackerman"
	spell_requirements = SPELL_REQUIRES_MIND
	cast_range = INFINITY // The range code doesn't work here, so we use our own, don't worry about it
	aim_assist = FALSE
	spell_max_level = 1 // God I hate actions
	cooldown_time = 5 MINUTES
	sparks_amt = 2
	ranged_mousepointer = 'icons/effects/mouse_pointers/override_machine_target.dmi'
	/// What we don't work on, will always not work on mobs because I know what you are
	var/static/list/emag_blacklist = list(
		/obj/machinery/satellite/meteor_shield,
		/obj/machinery/computer/communications,
		/obj/item/circuitboard/computer/communications,
		/obj/machinery/computer/arcade,
		/obj/item/circuitboard/computer/arcade,
		/obj/machinery/computer/emergency_shuttle,
		/obj/machinery/recycler,
		/obj/item/circuitboard/machine/recycler
	)
	/// How far away we can hack things
	var/hack_range = 2

/datum/action/cooldown/spell/pointed/hackerman_deck/is_valid_target(atom/cast_on)
	. = ..()

	if(ismob(cast_on) || is_type_in_list(cast_on, emag_blacklist))
		owner.balloon_alert(owner, "can't find data access point!")
		return FALSE

	if(get_dist(owner, cast_on) > hack_range)
		owner.balloon_alert(owner, "too far away!")
		return FALSE

	return TRUE

/datum/action/cooldown/spell/pointed/hackerman_deck/cast(atom/cast_on)
	. = ..()

	unset_click_ability(owner)

	playsound(owner, 'sound/effects/light_flicker.ogg', 50, TRUE)
	var/beam = owner.Beam(cast_on, icon_state = "light_beam", time = 5 SECONDS)

	owner.visible_message(span_bolddanger("[owner.name] makes an unusual buzzing sound as the air between [owner.p_them()] and [cast_on] crackles."), \
			span_bolddanger("The air between you and [cast_on] begins to crackle audibly as the Binyat gets to work."))

	if(!do_after(owner, 5 SECONDS, cast_on, IGNORE_SLOWDOWNS))
		qdel(beam)
		StartCooldown(1 SECONDS) // Resets the spell to working after a second, just so its not spammed
		return

	if(!cast_on.emag_act(owner))
		owner.balloon_alert(owner, "can't hack this!")
		StartCooldown(1 SECONDS) // Resets the spell to working after a second, just so its not spammed
		return

	owner.log_message("hacked [key_name(cast_on)] from [get_dist(owner, cast_on)] tiles away using a wireless hacking implant", LOG_ATTACK)
	cast_on.forensics?.add_hacking_implant_trace()
	cast_on.add_hiddenprint(owner)

	playsound(cast_on, 'sound/machines/terminal/terminal_processing.ogg', 15, TRUE)

	var/mob/living/carbon/human/human_owner = owner

	human_owner.adjust_bodytemperature(HACKERMAN_DECK_TEMPERATURE_INCREASE)

/obj/item/organ/cyberimp/hackerman_deck/emp_act(severity)
	. = ..()
	if(!owner || . & EMP_PROTECT_SELF)
		return
	var/mob/living/carbon/human/human_owner = owner

	human_owner.adjust_bodytemperature(HACKERMAN_DECK_EMP_TEMPERATURE_INCREASE)
	human_owner.adjust_fire_stacks(2)
	human_owner.ignite_mob()
	to_chat(owner, span_warning("You can feel the implant in your head malfunction and begin to severely overheat!"))

/datum/forensics/proc/add_hacking_implant_trace()
	LAZYSET(fibers, HACKING_FORENSICS_SUCCESS_MESSAGE, HACKING_FORENSICS_SUCCESS_MESSAGE)

// CHEST IMPLANTS
/obj/item/organ/cyberimp/brain/wound_scanner
	name = "internal wound analyzer chip"
	desc = "A simple implanted health monitoring chip to scan for wounds and give treatment instructions, relayed to the brain."
	slot = ORGAN_SLOT_BRAIN_AID
	icon = 'icons/obj/devices/circuitry_n_data.dmi'
	icon_state = "cpu_super"
	w_class = WEIGHT_CLASS_SMALL
	var/obj/item/healthanalyzer/simple/fakescanner
	COOLDOWN_DECLARE(rescan_timer)

/obj/item/organ/cyberimp/brain/wound_scanner/Initialize(mapload)
	. = ..()
	fakescanner = new /obj/item/healthanalyzer/simple

/obj/item/organ/cyberimp/brain/wound_scanner/on_mob_insert(mob/living/carbon/receiver)
	. = ..()
	RegisterSignal(receiver, COMSIG_CARBON_SELF_CHECK_FOR_INJURIES, PROC_REF(usescanner))

/obj/item/organ/cyberimp/brain/wound_scanner/on_mob_remove(mob/living/carbon/implant_owner)
	. = ..()
	UnregisterSignal(implant_owner, COMSIG_CARBON_SELF_CHECK_FOR_INJURIES)

/obj/item/organ/cyberimp/brain/wound_scanner/proc/usescanner(mob/living/carbon/user, rescan_timer)
	SIGNAL_HANDLER
	if(!COOLDOWN_FINISHED(src, rescan_timer))
		return
	woundscan(owner, owner, fakescanner, simple_scan = TRUE)
	COOLDOWN_START(src, rescan_timer, 15 SECONDS)

#undef HACKERMAN_DECK_TEMPERATURE_INCREASE
#undef HACKERMAN_DECK_EMP_TEMPERATURE_INCREASE
#undef HACKING_FORENSICS_SUCCESS_MESSAGE
