/datum/component/amputating_limbs/amputate(mob/living/surgeon, mob/living/carbon/victim, obj/item/bodypart/to_remove)
	var/mob/living/living_parent = parent
	var/let_off_easy = ismining(living_parent)
	if(surgery_time > 0 SECONDS)
		var/warning_text = let_off_easy ? "[surgeon] is crushing the [to_remove] on [victim]!" : "[surgeon] is [surgery_verb] the [to_remove] off of [victim]!"
		surgeon.visible_message(span_warning(warning_text))
	if (surgery_time > 0 && !do_after(surgeon, delay = surgery_time, target = victim))
		return
	if(let_off_easy)
		to_remove.receive_damage(brute = 20, wound_bonus = 150)
	else
		to_remove.dismember()

/datum/action/cooldown/mob_cooldown/devour
	desc = "Burrow underground, and then move to your target to strip their flesh. Short cooldown, but your target must be unconscious."
