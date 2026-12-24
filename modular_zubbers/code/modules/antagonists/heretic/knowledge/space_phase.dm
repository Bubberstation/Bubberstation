/datum/heretic_knowledge/spell/space_phase
	desc = "Grants you Space Phase, a spell that allows you to move freely through space. \
		You can only phase in and out when you are on a space or misc turf. Has a short windup period before activating."
	drafting_tier = 0 // cosmic main path knowledge

/datum/action/cooldown/spell/jaunt/space_crawl
	cooldown_time = 30 SECONDS

/datum/action/cooldown/spell/jaunt/space_crawl/StartCooldown(override_cooldown_time, override_melee_cooldown_time)
	if(!is_jaunting(owner))
		return ..()
	else
		return

/datum/action/cooldown/spell/jaunt/space_crawl/before_cast(atom/cast_on)
	. = ..()

	if (!is_jaunting(owner))
		owner.balloon_alert_to_viewers("phasing out...")
		if (!do_after(owner, 2 SECONDS, owner, IGNORE_HELD_ITEM|IGNORE_SLOWDOWNS|IGNORE_USER_LOC_CHANGE|IGNORE_TARGET_LOC_CHANGE))
			return SPELL_CANCEL_CAST
