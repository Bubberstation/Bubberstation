/**
 * Fixed turf air.
 *
 * With SSair switched off (see no_atmos.dm) nothing would ever refill a turf's air,
 * so a mob standing still would slowly breathe its tile empty. Instead, every open
 * turf gets one of these: a gas mixture that always holds the turf's initial_gas_mix.
 *
 * - Anything taking gas out (breathing, scrubbers, pumps) gets a normal, mutable copy,
 *   and the turf keeps its air.
 * - Anything putting gas in (exhaling, canisters, gas reactions) is ignored.
 * - Temperature never changes.
 *
 * The mixture's numbers still exist, so analyzers, air alarms and mob breathing
 * keep working as before.
 */
/datum/gas_mixture/immutable/planetary/fixed

/// Returns a normal, mutable gas mixture holding the same gas as us.
/datum/gas_mixture/immutable/planetary/fixed/proc/mutable_copy()
	var/datum/gas_mixture/turf/copy = new(volume)
	copy.temperature = temperature
	var/list/copy_moles = copy.moles
	var/list/copy_moles_archive = copy.moles_archive
	for(var/gas_id, value in moles)
		copy_moles[gas_id] = value
		copy_moles_archive[gas_id] = 0
	return copy

// The parent types build removed gas with `new type`, which for an immutable
// mixture would give a mixture that empties itself. Hand out mutable copies instead.
/datum/gas_mixture/immutable/planetary/fixed/copy()
	return mutable_copy()

/datum/gas_mixture/immutable/planetary/fixed/remove(amount)
	var/datum/gas_mixture/copy = mutable_copy()
	return copy.remove(amount)

/datum/gas_mixture/immutable/planetary/fixed/remove_ratio(ratio)
	var/datum/gas_mixture/copy = mutable_copy()
	return copy.remove_ratio(ratio)

/datum/gas_mixture/immutable/planetary/fixed/remove_specific(gas_id, amount)
	var/datum/gas_mixture/copy = mutable_copy()
	return copy.remove_specific(gas_id, amount)

/datum/gas_mixture/immutable/planetary/fixed/remove_specific_ratio(gas_id, ratio)
	var/datum/gas_mixture/copy = mutable_copy()
	return copy.remove_specific_ratio(gas_id, ratio)

// Every other mutating proc on /datum/gas_mixture ends with garbage_collect(),
// which for us resets to the initial gas. set_temperature() does not, so block it.
/datum/gas_mixture/immutable/planetary/fixed/set_temperature(target_temp)
	return

/turf/open/create_gas_mixture()
	if(isspaceturf(src))
		return ..()

	// One parsed template per gas string; each turf gets its own cheap instance that
	// shares the template's (never modified) initial_gas list.
	var/static/list/templates = list()
	var/datum/gas_mixture/immutable/planetary/fixed/template = templates[initial_gas_mix]
	if(!template)
		template = new
		template.parse_string_immutable(initial_gas_mix)
		if(isnull(template.initial_temperature))
			template.initial_temperature = T20C
		templates[initial_gas_mix] = template

	var/datum/gas_mixture/immutable/planetary/fixed/mix = new
	mix.initial_gas = template.initial_gas
	mix.initial_temperature = template.initial_temperature

	// Same rule as the parent proc: a turf whose temperature was changed (by its type or
	// by a mapper) uses that temperature instead of the gas string's.
	var/turf/parent = parent_type
	if(temperature != initial(temperature) || temperature != initial(parent.temperature))
		mix.initial_temperature = temperature

	mix.garbage_collect()
	return mix
