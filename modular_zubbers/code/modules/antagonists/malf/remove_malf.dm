
#define MOFFSON_ANTIVIRUS_ACTION "PRG_Moffson"
#define MOFFSON_SCAN_INTERVAL (2 SECONDS)
#define MOFFSON_SCAN_TICKS 15
#define MOFFSON_DETECTION_CHANCE 12
#define MOFFSON_PROMPT_TIMEOUT (15 SECONDS)

/obj/machinery/computer/aifixer
	var/datum/moffson_scan/moffson_scan

/obj/item/modular_computer/
	var/datum/moffson_scan/moffson_scan

/obj/item/modular_computer/proc/get_moffson_scan(atom/source)
	return moffson_scan

/obj/machinery/computer/aifixer/proc/get_moffson_scan(atom/source)
	return moffson_scan

/datum/moffson_scan
	var/mob/living/silicon/ai/target
	var/atom/movable/source
	var/active = TRUE
	var/ticks_remaining = MOFFSON_SCAN_TICKS
	var/timer_id

/datum/moffson_scan/New(target, source)
	src.target = target
	src.source = source

/datum/moffson_scan/proc/start()
	schedule_tick()

/datum/moffson_scan/Destroy(force)
	cleanup()
	return ..()

/datum/moffson_scan/proc/finish()
	if(!active)
		return
	active = FALSE
	cleanup()
	qdel(src)

/datum/moffson_scan/proc/cleanup()
	if(timer_id)
		deltimer(timer_id)
		timer_id = null
	target = null
	source = null

/datum/moffson_scan/proc/schedule_tick()
	timer_id = addtimer(CALLBACK(src, PROC_REF(tick)), MOFFSON_SCAN_INTERVAL, TIMER_STOPPABLE)

/datum/moffson_scan/proc/tick()
	timer_id = null
	if(!active)
		return
	if(!is_target_contained())
		finish()
		return
	if(ticks_remaining <= 0)
		complete_scan()
		return
	ticks_remaining--
	if(!scan_tick())
		return
	schedule_tick()

/// Whether the scanned AI is still inside the machine broadcasting Dr. Moffson.
/// The AI can be downloaded to an intelliCard or moved to another terminal,
/// in which case the scan has nothing left to work with and should end.
/datum/moffson_scan/proc/is_target_contained()
	if(QDELETED(target) || QDELETED(source))
		return FALSE
	for(var/atom/check = target.loc; check; check = check.loc)
		if(check == source)
			return TRUE
	return FALSE

/// Runs one tick of scanning. Returns FALSE if the scan concluded during this tick.
/datum/moffson_scan/proc/scan_tick()
	if(prob(MOFFSON_DETECTION_CHANCE))
		return detect_malware()
	return TRUE

/datum/moffson_scan/proc/detect_malware()
	source.say("Malicious Virus Detected in AI Runtimes. Doctor Moffson is attempting to quarantine the malicious files.")
	var/choice = tgui_alert(
		target,
		message = "Doctor Moffson is trying to delete your out-of-line programming! Do you want to give up your malf status for RP purposes?",
		title = "Defeated.",
		buttons = list("Accept Defeat.", "Never!"),
		timeout = MOFFSON_PROMPT_TIMEOUT,
	)
	if(!active)
		return FALSE
	if(!is_target_contained())
		finish()
		return FALSE
	if(choice != "Accept Defeat.")
		return TRUE // Refused or timed out; the scan continues.
	resolve_defeat()
	return FALSE

/datum/moffson_scan/proc/resolve_defeat()
	var/mob/living/silicon/ai/ai = target
	if(ai?.mind?.has_antag_datum(/datum/antagonist/malf_ai))
		ai.mind.remove_antag_datum(/datum/antagonist/malf_ai)
		source.say("Malicious files successfully deleted. Thank you for subscribing to Doctor Moffson Antivirus!")
		playsound(ai, 'sound/machines/ping.ogg')
	else
		source.say("I/O error in attempt to remove malicious files. Please try again later.")
		playsound(ai, 'sound/machines/buzz/buzz-two.ogg')
	finish()

/datum/moffson_scan/proc/complete_scan()
	source.say("Scan complete. No malicious files found. Thank you for subscribing to Doctor Moffson Antivirus!")
	to_chat(target, span_notice("Dr. Moffson Antivirus has finished scanning you. You appear to be clean!"))
	finish()


/obj/machinery/computer/aifixer/ui_act(action, params)
	. = ..()
	if(. || action != MOFFSON_ANTIVIRUS_ACTION)
		return

	var/mob/living/silicon/ai/ai = occupier
	if(!ai)
		to_chat(usr, span_warning("Please transfer an AI unit before running Dr. Moffson Antivirus."))
		return
	if(ai.stat == DEAD)
		to_chat(usr, span_warning("[ai.name] is nonfunctional. Dr. Moffson Antivirus cannot scan a dead AI."))
		return
	if(get_moffson_scan(src))
		to_chat(usr, span_warning("Dr. Moffson Antivirus is already scanning [ai.name]!"))
		return
	. = TRUE
	to_chat(usr, span_notice("Dr. Moffson Antivirus is scanning your AI for corruption."))
	playsound(src, 'sound/machines/terminal/terminal_prompt_confirm.ogg', 25, FALSE)
	moffson_scan = new /datum/moffson_scan(ai, src)
	moffson_scan.start()
	ai.notify_revival("Dr. Moffson is debugging your programming!", source = src)


/obj/machinery/computer/aifixer/ui_data(mob/user)
	. = ..()
	.["scanning"] = !!get_moffson_scan(src)

/datum/computer_file/program/ai_restorer/ui_act(action, params)
	. = ..()
	if(. || action != MOFFSON_ANTIVIRUS_ACTION)
		return
	var/mob/living/silicon/ai/ai = stored_card?.AI
	if(!ai || !computer)
		to_chat(usr, span_warning("Please insert an intelliCard containing an AI before running Dr. Moffson Antivirus."))
		return
	if(ai.stat == DEAD)
		to_chat(usr, span_warning("[ai.name] is nonfunctional. Dr. Moffson Antivirus cannot scan a dead AI."))
		return
	if(computer.get_moffson_scan(computer))
		to_chat(usr, span_warning("Dr. Moffson Antivirus is already scanning [ai.name]!"))
		return

	. = TRUE
	to_chat(usr, span_notice("Dr. Moffson Antivirus is scanning your AI for corruption."))
	playsound(computer, 'sound/machines/terminal/terminal_prompt_confirm.ogg', 25, FALSE)
	ai.notify_revival("Dr. Moffson is debugging your programming!", source = computer)
	computer.moffson_scan = new /datum/moffson_scan(ai, computer)
	computer.moffson_scan.start()

/datum/computer_file/program/ai_restorer/ui_data(mob/user)
	. = ..()
	.["scanning"] = !!computer.get_moffson_scan(computer)

#undef MOFFSON_ANTIVIRUS_ACTION
#undef MOFFSON_SCAN_INTERVAL
#undef MOFFSON_SCAN_TICKS
#undef MOFFSON_DETECTION_CHANCE
#undef MOFFSON_PROMPT_TIMEOUT
