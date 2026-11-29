/datum/quirk/theobromine_intolerance
	name = "Theobromine Intolerance"
	desc = "Your physiology is unable to digest theobromine properly, resulting in toxin build-up if cocoa products are consumed."
	value = -1
	medical_record_text = "Patient's physiology is unable to process theobromine. Excessive consumption will lead to fatal toxin build-up."
	gain_text = span_danger("You feel like eating chocolate is a bad idea.")
	lose_text = span_notice("You feel like eating chocolate is a great idea!")
	icon = FA_ICON_COOKIE_BITE
	mail_goodies = list(/obj/item/food/chocolatebar, /obj/item/reagent_containers/cup/glass/waterbottle/tea) //Tea to remove some of the toxins if you do eat chocolate.
	species_blacklist = list(SPECIES_VULP)

/datum/reagent/consumable/coco/on_mob_life(mob/living/carbon/affected_mob, seconds_per_tick, times_fired) //Turns out there's not that many foods labeled "chocolate" that actually contain cocoa but whatever
	. = ..()
	if(affected_mob.has_quirk(/datum/quirk/theobromine_intolerance))
		affected_mob.adjust_tox_loss(3 * seconds_per_tick)
