/datum/weather/particle/ash_storm/can_weather_act_mob(mob/living/mob_to_check)
	if(mob_to_check.stat == DEAD)
		return
	return ..()
