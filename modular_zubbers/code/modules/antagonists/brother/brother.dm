/datum/antagonist/brother/finalize_brother()
	if(owner && owner.current)
		var/datum/status_effect/agent_pinpointer/brother/pinpointer = owner.current.apply_status_effect(/datum/status_effect/agent_pinpointer/brother)
		pinpointer.bb_team = team
	. = ..()
