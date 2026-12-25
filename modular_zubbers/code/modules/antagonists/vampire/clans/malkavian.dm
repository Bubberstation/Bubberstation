/datum/vampire_clan/malkavian
	name = CLAN_MALKAVIAN
	description = "Malkavians are the brood of Malkav and one of the great vampiric clans. They are deranged vampires, afflicted with the insanity of their Antediluvian progenitor.\n\n\
		Members of the clan have assumed the roles of seers and oracles among Kindred and kine, eerie figures bound by strange compulsions and the ability to perceive what others cannot.\n\n\
		They are also notorious pranksters whose 'jokes' range from silly to sadistic. Against all odds, however, the children of Malkav are among the oldest surviving vampiric lineages.\n\n\
		A Malkavian sees through walls, suffers permanent hallucinations, and can step through Phobetor tears. Their prophecies burst out at random, and only Blush of Life keeps them quiet."
	join_icon_state = "malkavian"
	joinable_clan = TRUE
	default_humanity = 8
	join_description = "Shattered seers plagued by visions and fractured speech, privy to truths no sane mind can bear. They slip through Phobetor tears, rifts in space only they can see, and their sight pierces walls. Their prophecies spill out unbidden, unless Blush of Life holds their tongue."
	discipline_types = list(
		/datum/discipline/auspex/malkavian,
		/datum/discipline/obfuscate,
		/datum/discipline/dementation,
	)

	/// The prob chance of a malkavian spouting a revelation.
	var/max_madness_chance = 10
	var/min_madness_chance = 5
	/// The fear our favorite vassal was given, kept so we only cure that one and not a phobia they chose themselves.
	var/datum/brain_trauma/mild/phobia/favorite_phobia

/datum/vampire_clan/malkavian/Destroy(force)
	favorite_phobia = null
	return ..()

/datum/vampire_clan/malkavian/on_join()
	. = ..()
	vampiredatum.owner.current.playsound_local(get_turf(vampiredatum.owner.current), 'sound/music/antag/creepalert.ogg', 80, FALSE, pressure_affected = FALSE, use_reverb = FALSE)
	to_chat(vampiredatum.owner.current, span_hypnophrase("Welcome, childe of Malkav..."))

/datum/vampire_clan/malkavian/apply_effects(mob/living/body)
	if(iscarbon(body))
		var/mob/living/carbon/carbon_body = body
		carbon_body.gain_trauma(/datum/brain_trauma/mild/hallucinations, TRAUMA_RESILIENCE_ABSOLUTE)
		carbon_body.gain_trauma(/datum/brain_trauma/special/bluespace_prophet/phobetor, TRAUMA_RESILIENCE_ABSOLUTE)

	ADD_TRAIT(body, TRAIT_XRAY_VISION, TRAIT_VAMPIRE)
	body.update_sight()

/datum/vampire_clan/malkavian/remove_effects(mob/living/body)
	if(iscarbon(body))
		var/mob/living/carbon/carbon_body = body
		carbon_body.cure_trauma_type(/datum/brain_trauma/mild/hallucinations, TRAUMA_RESILIENCE_ABSOLUTE)
		carbon_body.cure_trauma_type(/datum/brain_trauma/special/bluespace_prophet/phobetor, TRAUMA_RESILIENCE_ABSOLUTE)

	REMOVE_TRAIT(body, TRAIT_XRAY_VISION, TRAIT_VAMPIRE)
	body.update_sight()

/datum/vampire_clan/malkavian/apply_favorite_effects(mob/living/body)
	if(iscarbon(body))
		var/mob/living/carbon/carbon_body = body
		favorite_phobia = carbon_body.gain_trauma(/datum/brain_trauma/mild/phobia, TRAUMA_RESILIENCE_ABSOLUTE)

/datum/vampire_clan/malkavian/remove_favorite_effects(mob/living/body)
	QDEL_NULL(favorite_phobia)

/datum/vampire_clan/malkavian/handle_clan_life()
	. = ..()
	var/mob/living/living_vampire = vampiredatum.owner.current
	// Using linear interpolation to calculate the chance of a revelation. The more humanity lost, the higher the chance.
	// This is the reversed version since we want to increase the prob as the number decreases.
	// Equation: interpolated value = end + normalized factor * (start - end)
	// normalized factor(between 0 and 1, in decimals)
	var/humanity_lost_modifier = clamp((default_humanity - vampiredatum.humanity) / default_humanity, 0, 1)
	if(humanity_lost_modifier == 0)
		// 0 * anything = 0, this makes having 0 humanity not max out the chance.
		humanity_lost_modifier = 1
	var/interpolated_chance = max_madness_chance + humanity_lost_modifier * (min_madness_chance - max_madness_chance)
	var/madness_chance = clamp(interpolated_chance, min_madness_chance, max_madness_chance)
	if(!prob(madness_chance) || IS_UNCONSCIOUS_OR_CRIT(living_vampire) || HAS_TRAIT(living_vampire, TRAIT_BLUSH_OF_LIFE))
		return
	var/message = pick(strings("malkavian_revelations.json", "revelations", "modular_zubbers/strings/vampires"))
	INVOKE_ASYNC(living_vampire, TYPE_PROC_REF(/atom/movable, say), message, forced = "Malkavian Revelation")

/datum/vampire_clan/malkavian/on_exit_torpor()
	var/mob/living/carbon/carbon_vampire = vampiredatum.owner.current
	if(istype(carbon_vampire))
		carbon_vampire.gain_trauma(/datum/brain_trauma/mild/hallucinations, TRAUMA_RESILIENCE_ABSOLUTE)
		carbon_vampire.gain_trauma(/datum/brain_trauma/special/bluespace_prophet/phobetor, TRAUMA_RESILIENCE_ABSOLUTE)

/datum/vampire_clan/malkavian/auspex_read_extras(mob/living/target, list/lines)
	for(var/category in target.mob_mood?.mood_events)
		var/datum/mood_event/event = target.mob_mood.mood_events[category]
		if(event.description)
			lines += span_hypnophrase(event.description)
	if(IS_VASSAL(target) || target.has_status_effect(/datum/status_effect/blood_bond))
		lines += span_hypnophrase("[target.p_They()] [target.p_have()] tasted vampire blood.")
