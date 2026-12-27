/datum/action/cooldown/spell/cosmic_rune/before_cast(atom/cast_on)
	. = ..()

	owner.balloon_alert_to_viewers("invoking rune...")
	if (!do_after(owner, 5 SECONDS, owner, IGNORE_HELD_ITEM))
		return SPELL_CANCEL_CAST

/datum/heretic_knowledge_tree_column/cosmic
	knowledge_tier2 = /datum/heretic_knowledge/spell/space_phase
	guaranteed_side_tier2 = /datum/heretic_knowledge/spell/star_blast

/datum/heretic_knowledge/spell/star_blast
	drafting_tier = 4
