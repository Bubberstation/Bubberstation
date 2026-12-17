/datum/component/heat_source
	dupe_mode = COMPONENT_DUPE_UNIQUE

	var/heat_output = 0
	var/heat_range = 1
	var/target_temperature = T20C

	VAR_PRIVATE/list/alerts = list()
	VAR_PRIVATE/alert_category = ""

/datum/component/heat_source/Initialize(_heat_output, _heat_power = 1 JOULES, _range = 1, _target_temperature = T20C)
	if(!isatom(parent))
		return COMPONENT_INCOMPATIBLE

	heat_output = _heat_output * _heat_power
	heat_range = _range
	target_temperature = _target_temperature
	alert_category = "heat_source_[REF(parent)]"

	RegisterSignal(parent, COMSIG_QDELETING, PROC_REF(on_parent_delete))

	START_PROCESSING(SSobj, src)


/datum/component/heat_source/Destroy(force)
	. = ..()
	STOP_PROCESSING(SSobj, src)
	for(var/mob/living/alert_holder as anything in alerts)
		alert_holder.clear_alert(alert_category)
	alerts.Cut()

/datum/component/heat_source/proc/on_parent_delete(datum/source)
	SIGNAL_HANDLER
	qdel(src)

/datum/component/heat_source/process(seconds_per_tick)
	var/atom/movable/AM = parent
	if(QDELETED(AM))
		qdel(src)
		return

	for (var/mob/living/remove_alert_from as anything in alerts)
		remove_alert_from.clear_alert(alert_category)
		alerts -= remove_alert_from

	if(heat_range > 0)
		for(var/mob/living/L in range(heat_range, parent))
			var/atom/movable/screen/alert/heating/alert = L.throw_alert(alert_category, /atom/movable/screen/alert/heating, new_master = parent)
			alert.desc = "[parent] is warming you."
			alerts[L] = TRUE

			var/dist = get_dist(AM, L)
			if(dist == 0)
				dist = 1
			var/heat_energy = (heat_output * seconds_per_tick) / 2000
			var/effective_heat = heat_energy / (1 + dist * 2)
			SEND_SIGNAL(L, COMSIG_MOB_HEAT_SOURCE_ACT, src, effective_heat * seconds_per_tick, target_temperature)


/atom/movable/screen/alert/heating
	name = "Heating"
	icon_state = "template"
	use_user_hud_icon = TRUE

/atom/movable/screen/fullscreen/cold_effect
	icon = 'modular_zubbers/icons/fenysha_events/fullscreen/fullscreen_effects.dmi'
	icon_state = "hypothermiaoverlay"
