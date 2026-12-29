/datum/status_effect/agent_pinpointer/brother
	id = "brother_pinpointer"
	alert_type = /atom/movable/screen/alert/status_effect/agent_pinpointer/brother
	tick_interval = 2 SECONDS
	var/datum/team/brother_team/bb_team
	var/datum/mind/set_target

	minimum_range = 2
	range_fuzz_factor = 0

/atom/movable/screen/alert/status_effect/agent_pinpointer/brother
	name = "Blood Brother Integrated Pinpointer"
	desc = "Even stealthier than a normal implant."

/datum/status_effect/agent_pinpointer/brother/scan_for_target()
	scan_target = null
	if(set_target)
		scan_target = set_target.current
		return
	var/list/brothers = bb_team.members - owner.mind
	if(!length(brothers))
		return
	var/datum/mind/picked = pick(brothers)
	scan_target = picked.current
	set_target = picked

/atom/movable/screen/alert/status_effect/agent_pinpointer/brother/Click()
	if(attached_effect)
		var/datum/status_effect/agent_pinpointer/brother/effect = attached_effect
		effect.set_target = input(usr,"Select target to track","Pinpointer") as null|anything in effect.bb_team.members - effect.owner.mind
	. = ..()
