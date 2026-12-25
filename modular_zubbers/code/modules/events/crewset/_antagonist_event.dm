/datum/round_event_control/antagonist
	reoccurence_penalty_multiplier = 0
	track = EVENT_TRACK_CREWSET
	alert_observers = FALSE

	/// Restricted roles from the antag roll
	var/restricted_roles = list(JOB_AI, JOB_CYBORG)
	/// Restricted species from the antag roll
	var/restricted_species = list()
	/// How many baseline antags do we spawn
	var/base_antags = 1
	/// How many maximum antags can we spawn
	var/maximum_antags = 2
	/// Strict limit on how many antagonists of this type that should be in this round. 0 to ignore.
	var/maximum_antags_global = 0
	/// For this many players we'll add 1 up to the maximum antag amount
	var/denominator = 20
	/// The antag flag to be used
	var/antag_flag
	/// The antag datum to be applied
	var/antag_datum

	var/minimum_candidate_base = 1

	var/list/ruleset_lazy_templates

/datum/round_event_control/antagonist/New()
	. = ..()
	if(CONFIG_GET(flag/protect_roles_from_antagonist))
		restricted_roles |= get_config_blacklisted_roles()
	restricted_roles |= SSstation.antag_restricted_roles
	restricted_roles |= SSstation.antag_protected_roles
	if(CONFIG_GET(flag/protect_assistant_from_antagonist))
		restricted_roles |= JOB_ASSISTANT

/datum/round_event_control/antagonist/proc/get_config_blacklisted_roles()
	SHOULD_NOT_OVERRIDE(TRUE)
	var/list/blacklist = list()
	for(var/datum/job/job as anything in SSjob.all_occupations)
		var/is_protected = (job.job_flags & JOB_ANTAG_PROTECTED)
		var/is_blacklisted = (job.job_flags & JOB_ANTAG_BLACKLISTED)
		if(is_blacklisted || (CONFIG_GET(flag/protect_roles_from_antagonist) && is_protected))
			blacklist |= job.title
	if(CONFIG_GET(flag/protect_assistant_from_antagonist))
		restricted_roles |= JOB_ASSISTANT
	return blacklist

/datum/round_event_control/antagonist/can_spawn_event(players_amt, allow_magic = FALSE, popchecks = TRUE)
	. = ..()
	if(!.)
		return
	var/crew_antag_time_maximum = CONFIG_GET(number/disallow_crew_antags_time_threshold)
	if(crew_antag_time_maximum >= 0)
		if( (world.time-SSticker.round_start_time) >= (crew_antag_time_maximum MINUTES))
			return FALSE
	if(!roundstart && !SSgamemode.can_inject_antags())
		return FALSE
	if(!get_antag_amount())
		return FALSE
	var/list/candidates = get_candidates()
	if(candidates.len < get_minimum_candidates())
		return FALSE

/datum/round_event_control/antagonist/proc/get_minimum_candidates()
	return minimum_candidate_base

/datum/round_event_control/antagonist/proc/get_candidates()
	var/round_started = SSticker.HasRoundStarted()
	if(HAS_TRAIT(SSstation, STATION_TRAIT_HEAD_ANTAG))
		restricted_roles -= list(
		JOB_HEAD_OF_PERSONNEL,
		JOB_CHIEF_ENGINEER,
		JOB_CHIEF_MEDICAL_OFFICER,
		JOB_RESEARCH_DIRECTOR,
		JOB_QUARTERMASTER,
		)
	var/list/candidates = SSgamemode.get_candidates(antag_flag, pick_roundstart_players = !round_started, restricted_roles = restricted_roles, restricted_species = restricted_species, ignore_antag_prefs = ignoring_antag_prefs(), ignore_be_antag = ignoring_be_antag())
	return candidates

/datum/round_event_control/antagonist/solo
	typepath = /datum/round_event/antagonist/solo

/datum/round_event_control/antagonist/proc/get_antag_amount()

	var/people = SSgamemode.get_correct_popcount()
	var/amount = base_antags + FLOOR(people / denominator, 1)

	if(antag_datum && maximum_antags_global > 0)
		var/antag_slots_left = maximum_antags_global
		for(var/datum/antagonist/existing_antagonist as anything in GLOB.antagonists)
			if(QDELETED(existing_antagonist) || QDELETED(existing_antagonist.owner) || QDELETED(existing_antagonist.owner.current)) //This feels messy, but it just werks.
				continue
			if(!istype(existing_antagonist, antag_datum)) //Obviously ignore other antagonists.
				continue
			antag_slots_left-- //Slot is occupied.
			if(antag_slots_left <= 0) //No point in checking anymore.
				break
		amount = min(amount, antag_slots_left)

	return min(amount, maximum_antags)

/datum/round_event/antagonist
	fakeable = FALSE
	end_when = 60 //This is so prompted picking events have time to run //TODO: refactor events so they can be the masters of themselves, instead of relying on some weirdly timed vars
	// ALL of those variables are internal. Check the control event to change them
	/// The antag flag passed from control
	var/antag_flag
	/// The antag datum passed from control
	var/antag_datum
	/// The antag count passed from control
	var/antag_count
	/// The restricted roles (jobs) passed from control
	var/list/restricted_roles
	/// The minds we've setup in setup() and need to finalize in start()
	var/list/setup_minds = list()

/datum/round_event/antagonist/solo

/datum/round_event/antagonist/setup()
	load_vars(control)
	candidate_setup(control)
	template_setup(control)

/datum/round_event/antagonist/proc/load_vars(datum/round_event_control/antagonist/cast_control)
	// Set up all the different variables on the round_event. God isn't it ugly
	// Maybe move this to New() if possible? ~Waterpig
	antag_flag = cast_control.antag_flag
	antag_datum = cast_control.antag_datum
	antag_count = cast_control.get_antag_amount()
	restricted_roles = cast_control.restricted_roles

/datum/round_event/antagonist/proc/candidate_setup(datum/round_event_control/antagonist/cast_control)
	var/list/possible_candidates = cast_control.get_candidates()
	var/do_prompt = should_prompt_candidates(cast_control)
	if(do_prompt)
		possible_candidates = prompt_candidates(cast_control, possible_candidates)

	if(!length(possible_candidates))
		if(do_prompt)
			message_admins(span_yellowteamradio("Nobody accepted the [cast_control.name] prompt."))
			log_game("Nobody accepted the [cast_control.name] antagonist prompt.")
			return
		message_admins(span_yellowteamradio("[cast_control.name] failed to find any candidates!"))
		log_game("[cast_control.name] failed to find any candidates!")
		return

	if(do_prompt && possible_candidates.len < cast_control.get_minimum_candidates()) // This won't run if there aren't enough candidates when prompts are off
		message_admins(span_yellowteamradio("Not enough players accepted the [cast_control.name] prompt."))
		log_game("Not enough players accepted the [cast_control.name] antagonist prompt.")
		return

	for(var/i in 1 to antag_count)
		if(!length(possible_candidates)) //All out of options.
			break
		var/mob/candidate = pick_n_take(possible_candidates)
		setup_minds += candidate.mind
		candidate_roles_setup(candidate)

/datum/round_event/antagonist/proc/candidate_roles_setup(mob/candidate)
	SHOULD_CALL_PARENT(FALSE)

	LAZYADD(candidate.mind.special_roles, antag_flag)
	LAZYADDASSOC(SSjob.prevented_occupations, candidate.mind, restricted_roles)

/datum/round_event/antagonist/proc/drop_setup_mind(datum/mind/antag_mind)
	setup_minds -= antag_mind
	LAZYREMOVE(antag_mind.special_roles, antag_flag)
	LAZYREMOVE(SSjob.prevented_occupations, antag_mind)

/datum/round_event/antagonist/proc/template_setup(datum/round_event_control/antagonist/cast_control)
	for(var/template in cast_control.ruleset_lazy_templates)
		SSmapping.lazy_load_template(template)

/datum/round_event/antagonist/start()
	for(var/datum/mind/antag_mind as anything in setup_minds)
		if(!QDELETED(antag_mind.current) && !isnewplayer(antag_mind.current))
			continue
		drop_setup_mind(antag_mind)
		log_game("[key_name(antag_mind)] was selected for antagonist role [antag_flag] but never spawned, skipping.")
		message_admins(span_yellowteamradio("[key_name_admin(antag_mind)] was selected for antagonist role [antag_flag] but never spawned, skipping."))
	if(!length(setup_minds))
		return
	assign_antags()

/datum/round_event/antagonist/proc/assign_antags()
	for(var/datum/mind/antag_mind as anything in setup_minds)
		add_datum_to_mind(antag_mind)
		log_game("[antag_mind.current] was selected for antagonist role [antag_flag].")
		message_admins(span_yellowteamradio("[ADMIN_LOOKUPFLW(antag_mind.current)] was selected for antagonist role [antag_flag]."))

/datum/round_event/antagonist/proc/add_datum_to_mind(datum/mind/antag_mind)
	antag_mind.add_antag_datum(antag_datum)

/datum/round_event_control/antagonist/team
	typepath = /datum/round_event/antagonist/team
	minimum_candidate_base = 1

	var/antag_leader_datum

/datum/round_event_control/antagonist/team/New()
	. = ..()
	if(isnull(antag_leader_datum))
		antag_leader_datum = antag_datum

/datum/round_event/antagonist/team
	var/antag_leader_datum

/datum/round_event/antagonist/team/load_vars(datum/round_event_control/antagonist/team/cast_control)
	. = ..()
	antag_leader_datum = cast_control.antag_leader_datum
