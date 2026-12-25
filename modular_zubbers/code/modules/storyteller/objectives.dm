/// Gets one random objective for a traitor/bloodbrother
///
/// `traitor_datum` - Can be a team or an antagonist datum, depending on situation. Consult antag code
/// `antag_type` - Self explanatory, currently unused
///
/// Not fully implemented but here for the future when I hope to make storyteller objs.
/// Still, better to have it here as those two antags both use the same objective system
/// ~Waterpig
/datum/controller/subsystem/gamemode/proc/setup_antag_objective(datum/traitor_datum, antag_type)
	var/objective_type = pick_weight(GLOB.traitor_objective_weights)
	var/datum/objective/our_objective = new objective_type
	// Yes there is two paths here because owner isn't deprecated yet. Feel my pain
	if(istype(traitor_datum, /datum/antagonist))
		var/datum/antagonist/tot_datum = traitor_datum
		our_objective.owner = tot_datum.owner
		var/target = our_objective.find_target()
		if(isnull(target))
			our_objective.owner = null
			QDEL_NULL(our_objective)
			var/datum/objective/gimmick/gimmick_objective = new()
			gimmick_objective.owner = tot_datum.owner
			return gimmick_objective
		return our_objective
	// On the upside, once owner gets deprecated fully, you just retype traitor_datum into the team
	// and the code below (Without the typecheck, duh) will probably work for every antag
	// Which will be pretty and nice
	if(istype(traitor_datum, /datum/team))
		var/datum/team/team_datum = traitor_datum
		team_datum.add_objective(our_objective, TRUE)
		if(isnull(our_objective.target))
			team_datum.remove_objective(our_objective)
			QDEL_NULL(our_objective)
			var/datum/objective/gimmick/gimmick_objective = new()
			team_datum.add_objective(gimmick_objective, FALSE)
			return
