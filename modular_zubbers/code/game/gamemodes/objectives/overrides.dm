GLOBAL_LIST_INIT(traitor_objective_weights, list(
		/datum/objective/prison_breakout = OBJECTIVE_BREAKOUT_WEIGHT,
		/datum/objective/gimmick = OBJECTIVE_GIMMICK_WEIGHT,
		/datum/objective/steal = OBJECTIVE_STEAL_WEIGHT,
		/datum/objective/steal/heirloom_thief = OBJECTIVE_HEIRLOOM_STEAL_WEIGHT,
		/datum/objective/jailbreak/traitor = OBJECTIVE_HELP_ESCAPE_TRAITOR_WEIGHT,
		/datum/objective/jailbreak = OBJECTIVE_HELP_ESCAPE_WEIGHT,
	))

/datum/antagonist/traitor/forge_single_generic_objective()
	return SSgamemode.setup_antag_objective(src, src.type)

/datum/team/brother_team/forge_brother_objectives()
	for(var/i = 1 to max(1, CONFIG_GET(number/brother_objectives_amount) + (brothers_left > 2)))
		SSgamemode.setup_antag_objective(src, src.type)
	if(!locate(/datum/objective/escape) in objectives)
		add_objective(new /datum/objective/escape)

/datum/objective/jailbreak
	name = "help escape" // This was confusing, and it's not an actual jailbreak

/datum/team/proc/remove_objective(datum/objective/team_objective)
	for(var/datum/mind/mind in members)
		for(var/datum/antagonist/totty in mind.antag_datums)
			totty.objectives -= team_objective
	objectives -= team_objective
