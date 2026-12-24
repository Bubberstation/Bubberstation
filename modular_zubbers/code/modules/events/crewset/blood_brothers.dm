/datum/round_event_control/antagonist/team/blood_brother
	name = "Blood Brothers"
	roundstart = FALSE

	antag_flag = ROLE_BROTHER
	antag_datum = /datum/antagonist/brother
	maximum_antags_global = 6
	minimum_candidate_base = 2
	base_antags = 2
	maximum_antags = 3 // Teams of 3 brothers are the highest

	weight = 10
	min_players = 4
	tags = list(TAG_CREW_ANTAG)

	typepath = /datum/round_event/antagonist/team/blood_brother

/datum/round_event/antagonist/team/blood_brother
	VAR_PRIVATE
		datum/team/brother_team/bb_team

/datum/round_event/antagonist/team/blood_brother/add_datum_to_mind(datum/mind/antag_mind)
	if(isnull(bb_team))
		bb_team = new()
	antag_mind.add_antag_datum(antag_datum, bb_team)
