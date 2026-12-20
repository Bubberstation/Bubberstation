/obj/machinery/train_engine
	name = "Train Engine"
	desc = "Train's main propulsion system, which is essential for its movement and operation. \
			It requires a constant supply of power to propel the train."


	icon = 'modular_zubbers/icons/fenysha_events/machinery/96x96.dmi'
	icon_state = "train_engine"

	density = TRUE
	opacity = FALSE

	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF | FREEZE_PROOF
	flags_1 = SUPERMATTER_IGNORES_1

	processing_flags = START_PROCESSING_MANUALLY

	idle_power_usage = 1 KILO WATTS
	critical_machine = TRUE

	/// Power consumed while the train is moving.
	var/moving_power_usage = 60 KILO WATTS
	base_pixel_x = -32
	pixel_x = -32
	base_pixel_y = -32
	pixel_y = -32


/obj/machinery/train_engine/Initialize(mapload)
	. = ..()
	// A second engine must not steal the slot
	if(QDELETED(SStrain_controller.train_engine))
		SStrain_controller.train_engine = src
	SSpoints_of_interest.make_point_of_interest(src)
	begin_processing()


/obj/machinery/train_engine/Destroy(force)
	end_processing()
	if(SStrain_controller.train_engine == src)
		SStrain_controller.train_engine = null

	return ..()


/obj/machinery/train_engine/examine(mob/user)
	. = ..()

	if(SStrain_controller.is_moving())
		. += span_warning("The engine is currently operating at full capacity.")
		. += span_notice("Current power consumption: [active_power_usage] watts.")
	else
		. += span_notice("The engine is idle. The train is currently stationary.")


/obj/machinery/train_engine/process()
	if(!SStrain_controller.is_moving())
		return

	if(!powered() || !use_energy(moving_power_usage))
		balloon_alert_to_viewers("Insufficient power - train engine shutting down!")

		SStrain_controller.stop_moving()

		return



/// Minimum pressure of gases passing through the turbine
#define MINIMUM_TURBINE_PRESSURE 0.01
/// Returns the maximum pressure if it is below the value
#define PRESSURE_MAX(value) (max((value), MINIMUM_TURBINE_PRESSURE))
/// Minimum temperature for hot steam (in Kelvin, >373K for boiling water)
#define MIN_STEAM_TEMPERATURE 400

// Base class for train steam turbine parts
/obj/machinery/power/train_turbine
	name = "train steam turbine part"
	desc = "A component of the train's steam turbine. Consists of an inlet compressor, a core, and an outlet stator. Runs on hot water vapor, exhausts CO₂ into the atmosphere and cooled water through liquid pipes."
	icon = 'icons/obj/machines/engine/turbine.dmi'
	density = TRUE
	resistance_flags = FIRE_PROOF
	can_atmos_pass = ATMOS_PASS_DENSITY
	processing_flags = START_PROCESSING_MANUALLY

	/// Installed module (upgrade)
	var/obj/item/turbine_parts/installed_part
	/// Path to the module that can be installed
	var/obj/item/turbine_parts/part_path
	/// Internal gas mixture
	var/datum/gas_mixture/machine_gasmix
	/// Theoretical gas volume inside the part
	var/gas_theoretical_volume = 1000

	/// Reference to the turbine core (shared by all parts)
	var/obj/machinery/power/train_turbine/core_rotor/rotor

/obj/machinery/power/train_turbine/Initialize(mapload)
	. = ..()
	machine_gasmix = new()
	machine_gasmix.volume = gas_theoretical_volume

	if(part_path)
		installed_part = locate(part_path) in component_parts
		if(installed_part)
			component_parts -= installed_part

	air_update_turf(TRUE)
	update_appearance(UPDATE_OVERLAYS)
	register_context()

/obj/machinery/power/train_turbine/Destroy()
	air_update_turf(TRUE)
	QDEL_NULL(installed_part)
	QDEL_NULL(machine_gasmix)
	if(rotor)
		rotor.deactivate_parts()
	return ..()

/obj/machinery/power/train_turbine/proc/is_active()
	return rotor?.active || FALSE

/obj/machinery/power/train_turbine/proc/part_tier()
	return installed_part?.current_tier || TURBINE_PART_TIER_ONE

/// Transfers gases from one mixture to another, accounting for work and thermal effects
/obj/machinery/power/train_turbine/proc/transfer_gases(datum/gas_mixture/input_mix, datum/gas_mixture/output_mix, work_amount_to_remove = 0, intake_size = 1)
	var/output_pressure = PRESSURE_MAX(output_mix.return_pressure())
	var/datum/gas_mixture/transferred_gases = input_mix.pump_gas_to(output_mix, input_mix.return_pressure() * intake_size)
	if(!transferred_gases)
		return 0

	var/work_done = QUANTIZE(transferred_gases.total_moles()) * R_IDEAL_GAS_EQUATION * transferred_gases.temperature * log((transferred_gases.volume * PRESSURE_MAX(transferred_gases.return_pressure())) / (output_mix.volume * output_pressure)) * TURBINE_WORK_CONVERSION_MULTIPLIER
	if(work_amount_to_remove)
		work_done -= work_amount_to_remove

	var/output_mix_heat_capacity = output_mix.heat_capacity()
	if(!output_mix_heat_capacity)
		return 0
	work_done = min(work_done, (output_mix_heat_capacity * output_mix.temperature - output_mix_heat_capacity * TCMB) / TURBINE_HEAT_CONVERSION_MULTIPLIER)
	output_mix.temperature = max((output_mix.temperature * output_mix_heat_capacity + work_done * TURBINE_HEAT_CONVERSION_MULTIPLIER) / output_mix_heat_capacity, TCMB)
	return work_done


/datum/gas_machine_connector/reversed

/datum/gas_machine_connector/reversed/New(location, obj/machinery/connecting_machine, direction, gas_volume)
	. = ..()
	if(QDELETED(src) || isnull(gas_connector))
		return
	disconnect_connector()
	reconnect_connector()

/datum/gas_machine_connector/reversed/reconnect_connector()
	gas_connector.dir = REVERSE_DIR(connected_machine.dir)
	gas_connector.set_init_directions()
	gas_connector.atmos_init()
	var/obj/machinery/atmospherics/node = gas_connector.nodes[1]
	if(node)
		node.atmos_init()
		// add_member() would deref a null parent before SSair builds the pipeline
		if(node.return_pipenet())
			node.add_member(gas_connector)
		else
			SSair.add_to_rebuild_queue(node)
		gas_connector.update_parents()
	SSair.add_to_rebuild_queue(gas_connector)


/obj/machinery/power/train_turbine/inlet_compressor
	name = "train turbine inlet compressor"
	desc = "The inlet part of the train's steam turbine. Connects to pipes for the supply of hot water vapor."
	icon_state = "inlet_compressor"
	base_icon_state = "inlet_compressor"
	circuit = /obj/item/circuitboard/machine/train_turbine_compressor
	part_path = /obj/item/turbine_parts/compressor
	gas_theoretical_volume = 1000

	/// Steam intake regulator (0–1), 0 is closed
	var/intake_regulator = 0.5
	/// Compressor work this tick
	var/compressor_work = 0
	/// Pressure after the compressor
	var/compressor_pressure = MINIMUM_TURBINE_PRESSURE
	/// Atmos connector for the inlet pipes
	var/datum/gas_machine_connector/reversed/connector

/obj/machinery/power/train_turbine/inlet_compressor/post_machine_initialize()
	. = ..()
	connector = new(loc, src, null, CELL_VOLUME * 0.5)

/obj/machinery/power/train_turbine/inlet_compressor/Destroy()
	QDEL_NULL(connector)
	return ..()

/obj/machinery/power/train_turbine/inlet_compressor/proc/compress_gases()
	compressor_work = 0
	compressor_pressure = MINIMUM_TURBINE_PRESSURE

	if(!connector)
		return 0

	var/datum/gas_mixture/pipe_mix = connector.gas_connector.airs[1]
	if(!pipe_mix)
		return 0

	var/has_steam = pipe_mix.has_gas(/datum/gas/water_vapor, 1)
	var/temperature = pipe_mix.temperature
	if(!has_steam || temperature < MIN_STEAM_TEMPERATURE)
		return 0

	compressor_work = transfer_gases(pipe_mix, machine_gasmix, intake_size = intake_regulator)
	compressor_pressure = PRESSURE_MAX(machine_gasmix.return_pressure())

	return temperature


/datum/looping_sound/turbine_loop
	mid_sounds = 'modular_zubbers/sound/fenysha_events/turbine_loop.ogg'
	mid_length = 3 SECONDS
	volume = 60
	falloff_exponent = 3
	ignore_walls = FALSE


/obj/machinery/power/train_turbine/core_rotor
	name = "train turbine core (rotor)"
	desc = "The central part of the train's steam turbine. Controls RPM, temperature, and power generation. The higher the RPM, the more power - but also the greater the risk of overheating and destruction."
	icon_state = "core_rotor"
	base_icon_state = "core_rotor"
	circuit = /obj/item/circuitboard/machine/train_turbine_rotor
	part_path = /obj/item/turbine_parts/rotor
	gas_theoretical_volume = 3000

	var/active = FALSE
	var/rpm = 0
	var/max_rpm = 6000
	var/produced_energy = 0
	var/max_temperature = 1000
	/// Energy per RPM with a tier 1 stator
	var/efficiency_rate = 54
	var/work_time = 0
	var/damage = 0
	var/damage_archived = 0
	var/all_parts_connected = FALSE

	/// Water units per mole of steam, the inverse of the heater's moles per unit
	var/water_production_rate = 0.1
	/// RPM per (mole/sec of steam × K above the minimum steam temperature)
	var/power_per_throughput = 0.18
	/// Extra RPM per steam for each compressor tier
	var/compressor_tier_bonus = 0.25
	/// Extra max RPM for each rotor tier
	var/rotor_tier_rpm_bonus = 2000
	/// Extra power per RPM for each stator tier
	var/stator_tier_bonus = 0.25
	/// Steam through the rotor in moles/second, readout only
	var/steam_flow_rate = 0
	/// Steam flow below this shows a low flow warning on the console
	var/low_flow_threshold = 10
	/// Water pushed to the outlet in units/second, readout only
	var/water_output_rate = 0

	var/datum/looping_sound/turbine_loop/soundloop
	/// References to the adjacent parts
	var/obj/machinery/power/train_turbine/inlet_compressor/compressor
	var/obj/machinery/power/train_turbine/turbine_outlet/turbine

	COOLDOWN_DECLARE(turbine_damage_alert)
	COOLDOWN_DECLARE(turbine_effects_update)
	COOLDOWN_DECLARE(emergency_vent_cd)

/obj/machinery/power/train_turbine/core_rotor/Initialize(mapload)
	. = ..()
	if(mapload)
		new /obj/item/paper/guides/jobs/atmos/train_turbine(loc)
	soundloop = new(src)
	connect_to_network()

/obj/machinery/power/train_turbine/core_rotor/Destroy()
	// Before the soundloop goes, end_processing() stops it
	deactivate_parts()
	QDEL_NULL(soundloop)
	return ..()

/obj/machinery/power/train_turbine/core_rotor/begin_processing()
	. = ..()

/obj/machinery/power/train_turbine/core_rotor/end_processing()
	. = ..()
	soundloop?.stop()

/obj/machinery/power/train_turbine/core_rotor/is_active()
	return active

/obj/machinery/power/train_turbine/core_rotor/multitool_act(mob/living/user, obj/item/multitool/multitool)
	. = ITEM_INTERACT_FAILURE
	multitool.buffer = src
	activate_parts(user)
	balloon_alert(user, "turbine core saved to the multitool buffer.")
	return ITEM_INTERACT_SUCCESS

/obj/machinery/power/train_turbine/core_rotor/proc/update_effects()
	var/work_procentage = clamp(rpm / (max_rpm * 0.9), 0, 1)
	if(work_procentage < 0.1)
		soundloop.stop()
		return
	if(!soundloop.timer_id)
		soundloop.start()
	if(work_procentage >= 0.85 && soundloop.volume != 70)
		soundloop.volume = 100
		soundloop.extra_range = 10
	else if(work_procentage >= 0.4 && soundloop.volume != 50)
		soundloop.volume = 60
		soundloop.extra_range = 5
	else if(work_procentage >= 0.2 && soundloop.volume != 30)
		soundloop.volume = 40
		soundloop.extra_range = 0
	else if(work_procentage >= 0.1 && soundloop.volume != 20)
		soundloop.volume = 20
		soundloop.extra_range = 0
	else
		soundloop.extra_range = 0

	if(work_procentage >= 0.95)
		Shake(2, 1, 3 SECONDS)
		compressor.Shake(2, 1, 3 SECONDS)
		turbine.Shake(2, 1, 3 SECONDS)

/obj/machinery/power/train_turbine/core_rotor/process(seconds_per_tick)
	if((!active || !all_parts_connected || !powered(ignore_use_power = TRUE)) && rpm <= 0)
		work_time = 0
		deactivate_parts()
		return PROCESS_KILL

	var/inlet_temperature = compressor.compress_gases()
	if(!inlet_temperature || inlet_temperature < MIN_STEAM_TEMPERATURE)
		rpm = max(rpm - 50 * seconds_per_tick, 0)
		produced_energy = 0
		water_output_rate = 0
		steam_flow_rate = 0
		return

	var/datum/gas_mixture/compressor_gas = compressor.machine_gasmix
	var/available_steam = compressor_gas.has_gas(/datum/gas/water_vapor, 1) ? compressor_gas.moles[/datum/gas/water_vapor] : 0
	if(available_steam < 0.05)
		rpm = max(rpm - 500 * seconds_per_tick, 0)
		produced_energy = 0
		water_output_rate = 0
		steam_flow_rate = 0
		return

	var/steam_consumed = available_steam

	compressor_gas.moles[/datum/gas/water_vapor] -= steam_consumed
	compressor_gas.garbage_collect()

	var/compressor_multiplier = 1 + compressor_tier_bonus * (compressor.part_tier() - 1)
	var/stator_multiplier = 1 + stator_tier_bonus * (turbine.part_tier() - 1)

	steam_flow_rate = steam_consumed / seconds_per_tick
	var/temp_factor = max(inlet_temperature - MIN_STEAM_TEMPERATURE, 0)
	var/sustained_rpm = steam_flow_rate * temp_factor * power_per_throughput * compressor_multiplier
	rpm = lerp(rpm, sustained_rpm, 0.1)
	produced_energy = rpm * efficiency_rate * stator_multiplier

	var/water_produced = steam_consumed * water_production_rate * turbine.water_recovery()
	turbine.produce_water(water_produced)
	water_output_rate = water_produced / seconds_per_tick
	machine_gasmix.temperature = lerp(machine_gasmix.temperature, inlet_temperature * 0.8 + T20C * 0.2, 0.05)

	var/overheat = max(machine_gasmix.temperature - max_temperature, 0)
	if(overheat > 0)
		damage += overheat * 0.02 * seconds_per_tick
		if(damage > damage_archived + 1 && COOLDOWN_FINISHED(src, turbine_damage_alert))
			COOLDOWN_START(src, turbine_damage_alert, 10 SECONDS)
			playsound(src, 'sound/machines/engine_alert/engine_alert1.ogg', 100, FALSE)
			balloon_alert_to_viewers("OVERHEAT! Integrity [get_integrity()]%")

	var/safe_threshold = max_rpm * 0.9
	if(rpm > safe_threshold)
		damage += (rpm - safe_threshold) * 0.001 * seconds_per_tick
		if(damage > damage_archived + 1 && COOLDOWN_FINISHED(src, turbine_damage_alert))
			COOLDOWN_START(src, turbine_damage_alert, 10 SECONDS)
			playsound(src, 'sound/machines/engine_alert/engine_alert1.ogg', 100, FALSE)
			balloon_alert_to_viewers("Critical RPM! Integrity [get_integrity()]%")

	if(COOLDOWN_FINISHED(src, turbine_effects_update))
		COOLDOWN_START(src, turbine_effects_update, 3 SECONDS)
		update_effects()

	if(get_integrity() <= 0)
		explosion(src, devastation_range = 0, heavy_impact_range = 2, light_impact_range = 4)
		deconstruct(FALSE)
		return PROCESS_KILL

	work_time += seconds_per_tick
	add_avail(produced_energy * (1 + 0.1 * (work_time / (15 * 60))))
	apply_thrust_to_train()


/obj/machinery/power/train_turbine/core_rotor/get_integrity()
	return max(round(100 - (damage / 500) * 100, 0.01), 0)


/obj/machinery/power/train_turbine/core_rotor/proc/activate_parts(mob/user, check_only = FALSE)
	if(!check_only)
		compressor = locate() in orange(1, src)
		turbine = locate() in orange(1, src)

	if(QDELETED(compressor) || QDELETED(turbine))
		balloon_alert(user, "parts missing!")
		return FALSE

	all_parts_connected = TRUE

	if(!check_only)
		compressor.rotor = src
		turbine.rotor = src
		max_temperature = 1000 + (installed_part?.get_tier_value(TURBINE_MAX_TEMP) || 0) * 0.1
		max_rpm = initial(max_rpm) + rotor_tier_rpm_bonus * (part_tier() - 1)

	return TRUE


/obj/machinery/power/train_turbine/core_rotor/proc/deactivate_parts()
	active = FALSE
	all_parts_connected = FALSE
	rpm = 0
	produced_energy = 0
	steam_flow_rate = 0
	compressor?.rotor = null
	turbine?.rotor = null
	compressor = null
	turbine = null
	end_processing()


/obj/machinery/power/train_turbine/core_rotor/proc/toggle_power(force_off = FALSE)
	if(force_off || active)
		if(!active)
			return
		active = FALSE
		end_processing()
	else
		if(!activate_parts(check_only = TRUE))
			return
		active = TRUE
		begin_processing()
	update_appearance(UPDATE_OVERLAYS)
	compressor?.update_appearance(UPDATE_OVERLAYS)
	turbine?.update_appearance(UPDATE_OVERLAYS)


/obj/machinery/power/train_turbine/core_rotor/proc/emergency_vent()
	if(!active || QDELETED(compressor))
		return FALSE
	if(!COOLDOWN_FINISHED(src, emergency_vent_cd))
		return FALSE
	COOLDOWN_START(src, emergency_vent_cd, 30 SECONDS)

	var/turf/vent_turf = get_turf(compressor)
	var/obj/machinery/atmospherics/components/unary/inlet = compressor.connector?.gas_connector
	var/datum/pipeline/inlet_line = inlet?.parents[1]
	for(var/datum/gas_mixture/steam as anything in list(compressor.machine_gasmix, inlet?.airs[1], inlet_line?.air))
		if(steam)
			vent_turf.assume_air(steam.remove_ratio(1))
	rpm *= 0.5
	playsound(src, 'sound/machines/clockcult/steam_whoosh.ogg', 75, TRUE)
	balloon_alert_to_viewers("emergency vent!")
	return TRUE


/obj/machinery/power/train_turbine/core_rotor/proc/apply_thrust_to_train()
	// Train thrust logic should go here


// ====================================================================
// Outlet part: Stator (Turbine Outlet)
// ====================================================================
/obj/machinery/power/train_turbine/turbine_outlet
	name = "train turbine outlet stator"
	desc = "The outlet part of the train's steam turbine. Exhausts CO₂ into the atmosphere and routes cooled water through liquid pipes."
	icon_state = "inlet_compressor"
	base_icon_state = "inlet_compressor"
	circuit = /obj/item/circuitboard/machine/train_turbine_stator
	part_path = /obj/item/turbine_parts/stator
	gas_theoretical_volume = 6000

	var/turf/open/output_turf
	var/datum/component/plumbing/steam_turbine/plumbing


/obj/machinery/power/train_turbine/turbine_outlet/Initialize(mapload)
	. = ..()
	reagents = new(1000)
	reagents.my_atom = src

	plumbing = AddComponent(/datum/component/plumbing/steam_turbine)
	plumbing.enable()

/obj/machinery/power/train_turbine/turbine_outlet/Destroy()
	QDEL_NULL(plumbing)
	return ..()

/// Fraction of consumed steam returned as water
/obj/machinery/power/train_turbine/turbine_outlet/proc/water_recovery()
	switch(part_tier())
		if(TURBINE_PART_TIER_TWO)
			return 0.94
		if(TURBINE_PART_TIER_THREE)
			return 0.97
		if(TURBINE_PART_TIER_FOUR)
			return 1
	return 0.9

/obj/machinery/power/train_turbine/turbine_outlet/proc/produce_water(amount)
	reagents.add_reagent(/datum/reagent/water, amount)


/datum/component/plumbing/steam_turbine
	supply_connects = NORTH | SOUTH


/obj/machinery/computer/train_turbine_computer
	name = "train turbine control console"
	desc = "A computer for controlling the train's steam turbine. Tracks RPM, temperature, pressure, and integrity - like a nuclear reactor from Barotrauma, only steam-powered."
	icon_state = MAP_SWITCH("computer", "/obj/machinery/computer/train_turbine_computer")
	icon_screen = "alert:0"
	icon_keyboard = "atmos_key"
	circuit = /obj/item/circuitboard/computer/train_turbine_computer
	var/datum/weakref/rotor_ref
	var/mapping_id


/obj/machinery/computer/train_turbine_computer/post_machine_initialize()
	. = ..()
	if(!mapping_id)
		return
	for(var/obj/machinery/power/train_turbine/core_rotor/main as anything in SSmachines.get_machines_by_type_and_subtypes(/obj/machinery/power/train_turbine/core_rotor))
		if(main.id_tag != mapping_id)
			continue
		register_machine(main)
		break


/obj/machinery/computer/train_turbine_computer/multitool_act(mob/living/user, obj/item/multitool/multitool)
	. = ITEM_INTERACT_FAILURE
	if(!istype(multitool.buffer, /obj/machinery/power/train_turbine/core_rotor))
		to_chat(user, span_notice("The multitool buffer contains an incompatible device..."))
		return
	if(rotor_ref)
		to_chat(user, span_notice("Changing the console's bluespace network..."))
	if(!do_after(user, 0.2 SECONDS, src))
		return

	playsound(get_turf(user), 'sound/machines/click.ogg', 10, TRUE)
	register_machine(multitool.buffer)
	to_chat(user, span_notice("You linked the console to the turbine core from the multitool buffer."))
	return ITEM_INTERACT_SUCCESS


/obj/machinery/computer/train_turbine_computer/proc/register_machine(obj/machinery/power/train_turbine/core_rotor/machine)
	rotor_ref = WEAKREF(machine)

/// The linked core, falling back to the train's engine for consoles built in-round
/obj/machinery/computer/train_turbine_computer/proc/resolve_rotor()
	var/obj/machinery/power/train_turbine/core_rotor/linked = rotor_ref?.resolve()
	if(!QDELETED(linked))
		return linked
	linked = SStrain_controller.train_engine
	if(QDELETED(linked))
		return null
	register_machine(linked)
	return linked


/obj/machinery/computer/train_turbine_computer/ui_interact(mob/user, datum/tgui/ui)
	. = ..()
	var/obj/machinery/power/train_turbine/core_rotor/main_control = resolve_rotor()
	if(!QDELETED(main_control) && !main_control.activate_parts(user, check_only = TRUE))
		main_control.activate_parts(user)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "TrainTurbineComputer", name)
		ui.open()


/obj/machinery/computer/train_turbine_computer/ui_data(mob/user)
	. = list()

	var/obj/machinery/power/train_turbine/core_rotor/main_control = resolve_rotor()
	if(QDELETED(main_control) || !main_control.all_parts_connected)
		.["connected"] = FALSE
		return
	var/list/connector_airs = main_control.compressor?.connector?.gas_connector?.airs
	var/datum/gas_mixture/pipe_mix = length(connector_airs) ? connector_airs[1] : null
	.["compressor_too_cold"] = isnull(pipe_mix) || pipe_mix.temperature < MIN_STEAM_TEMPERATURE
	.["connected"] = TRUE
	.["active"] = main_control.active
	.["rpm"] = main_control.rpm
	.["power"] = energy_to_power(main_control.produced_energy)
	.["integrity"] = main_control.get_integrity()
	.["max_rpm"] = main_control.max_rpm
	.["max_temperature"] = main_control.max_temperature

	// Temperatures by section
	.["inlet_temp"] = main_control.compressor?.machine_gasmix?.temperature || T20C
	.["rotor_temp"] = main_control.machine_gasmix?.temperature || T20C
	.["outlet_temp"] = main_control.turbine?.machine_gasmix?.temperature || T20C

	// Pressures by section
	.["compressor_pressure"] = main_control.compressor?.compressor_pressure || MINIMUM_TURBINE_PRESSURE
	.["rotor_pressure"] = main_control.machine_gasmix?.return_pressure() || MINIMUM_TURBINE_PRESSURE
	.["outlet_water_volume"] = main_control.turbine?.reagents.total_volume || 0
	.["water_output_rate"] = main_control.water_output_rate

	.["regulator"] = main_control.compressor ? main_control.compressor.intake_regulator : 0
	.["steam_flow"] = main_control.steam_flow_rate
	.["low_flow"] = main_control.active && !.["compressor_too_cold"] && main_control.steam_flow_rate < main_control.low_flow_threshold
	.["vent_ready"] = COOLDOWN_FINISHED(main_control, emergency_vent_cd)
	.["water_production"] = main_control.water_production_rate


/obj/machinery/computer/train_turbine_computer/ui_act(action, list/params)
	. = ..()
	if(.)
		return

	var/obj/machinery/power/train_turbine/core_rotor/main_control = resolve_rotor()
	if(QDELETED(main_control))
		return FALSE

	switch(action)
		if("toggle_power")
			if(!main_control.active)
				if(!main_control.activate_parts(usr, check_only = TRUE))
					return FALSE
			else if(main_control.rpm > 0)
				return FALSE
			main_control.toggle_power()
			return TRUE

		if("regulate")
			var/val = params["regulate"]
			if(isnull(val))
				return FALSE
			if(QDELETED(main_control.compressor))
				return FALSE
			main_control.compressor.intake_regulator = clamp(text2num(val), 0, 1)
			return TRUE

		if("emergency_vent")
			main_control.emergency_vent()
			return TRUE


/datum/asset/simple/train_turbine_guide
	assets = list(
		"train_turbine_heaters.png" = 'modular_zubbers/icons/fenysha_events/guides/train_turbine_heaters.png',
		"train_turbine_power.png" = 'modular_zubbers/icons/fenysha_events/guides/train_turbine_power.png',
		"train_turbine_console.png" = 'modular_zubbers/icons/fenysha_events/guides/train_turbine_console.png',
	)

/obj/item/paper/guides/jobs/atmos/train_turbine
	name = "Paper - \"Quick Guide to the Train Turbine!\""

/obj/item/paper/guides/jobs/atmos/train_turbine/Initialize(mapload)
	. = ..()
	// advanced_html keeps the images and inline styles
	add_raw_text(guide_text(), advanced_html = TRUE)
	update_appearance()

/obj/item/paper/guides/jobs/atmos/train_turbine/ui_assets(mob/user)
	return ..() + get_asset_datum(/datum/asset/simple/train_turbine_guide)

/obj/item/paper/guides/jobs/atmos/train_turbine/proc/guide_text()
	var/datum/asset/simple/train_turbine_guide/images = get_asset_datum(/datum/asset/simple/train_turbine_guide)
	var/list/urls = images.get_url_mappings()
	var/heaters_url = urls["train_turbine_heaters.png"]
	var/power_url = urls["train_turbine_power.png"]
	var/console_url = urls["train_turbine_console.png"]
	var/list/html = list(
		"<div style='font-family:Verdana,sans-serif;font-size:12px;line-height:1.4'>",
		"<div style='text-align:center;font-size:18px;font-weight:bold'>Train Steam Turbine</div>",
		"<div style='text-align:center;font-size:11px;color:#555;margin-bottom:8px'>Quick operating guide</div>",
		"The turbine turns hot steam into power and condenses it back into water. The plasma heaters boil that water into steam again, so it runs in a loop.",
		"<div style='font-size:15px;font-weight:bold;border-bottom:2px solid #444;margin:14px 0 6px;padding-bottom:2px'>1. Make steam</div>",
		"<div style='text-align:center;margin:8px 0'><img src='[heaters_url]' style='width:250px;border:2px solid #444;border-radius:4px'><div style='font-size:11px;font-style:italic;color:#555;margin-top:3px'>Plasma heaters beside the canister port. White ducts bring water in, purple pipes carry steam out.</div></div>",
		"<ul style='margin:4px 0;padding-left:20px'>",
		"<li>Wrench a water vapor canister onto the port by the heaters and open its valve. This fills the loop the first time.</li>",
		"<li>Load plasma sheets into each heater, up to 50.</li>",
		"<li>Click a heater to switch it on. It stays on and runs whenever it has power, plasma and at least 10u of water.</li>",
		"<li>The compressor rejects steam colder than 400 K. Hotter steam gives more RPM.</li>",
		"</ul>",
		"<div style='font-size:15px;font-weight:bold;border-bottom:2px solid #444;margin:14px 0 6px;padding-bottom:2px'>2. Feed the turbine</div>",
		"<div style='text-align:center;margin:8px 0'><img src='[power_url]' style='width:250px;border:2px solid #444;border-radius:4px'><div style='font-size:11px;font-style:italic;color:#555;margin-top:3px'>The steam pump (centre) feeds the turbine. The SMES units on the right store its output.</div></div>",
		"<ul style='margin:4px 0;padding-left:20px'>",
		"<li>Turn on the steam pump and raise its pressure.</li>",
		"<li>The more steam is pushed in, the faster the turbine spins and the more power it makes.</li>",
		"<li>The pump is the throttle: lower the pressure to slow down.</li>",
		"</ul>",
		"<div style='font-size:15px;font-weight:bold;border-bottom:2px solid #444;margin:14px 0 6px;padding-bottom:2px'>3. Control console</div>",
		"<div style='text-align:center;margin:8px 0'><img src='[console_url]' style='width:100%;border:2px solid #444;border-radius:4px'><div style='font-size:11px;font-style:italic;color:#555;margin-top:3px'>The turbine control console.</div></div>",
		"<table style='border-collapse:collapse;width:100%;margin-top:6px'>",
		"<tr><td style='border:1px solid #888;padding:3px 6px;white-space:nowrap'><b>Power</b></td><td style='border:1px solid #888;padding:3px 6px'>Switches the turbine on and off. It can only be switched off at 0 RPM. A red note here means the steam at the inlet is colder than 400 K.</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px;white-space:nowrap'><b>Integrity</b></td><td style='border:1px solid #888;padding:3px 6px'>Rotor health. It drops while over 90% of maximum RPM, and at 0% the rotor explodes. You should really avoid this.</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px;white-space:nowrap'><b>Power Output</b></td><td style='border:1px solid #888;padding:3px 6px'>Power the turbine is making right now.</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px;white-space:nowrap'><b>Intake Regulator</b></td><td style='border:1px solid #888;padding:3px 6px'>How hard the compressor draws steam from the pipe. 0% will mean no gas will get  through.</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px;white-space:nowrap'><b>Steam Flow</b></td><td style='border:1px solid #888;padding:3px 6px'>Steam passing through the rotor. RPm is based on this.</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px;white-space:nowrap'><b>Emergency Gas Vent</b></td><td style='border:1px solid #888;padding:3px 6px'>Dumps the steam at the inlet into the room and halves the RPM. The steam is hot and any water in it is lost.</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px;white-space:nowrap'><b>RPM and bar</b></td><td style='border:1px solid #888;padding:3px 6px'>Current speed against the rotor's maximum. The bar reads OVERLOAD past the maximum.</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px;white-space:nowrap'><b>Temperatures</b></td><td style='border:1px solid #888;padding:3px 6px'>Steam temperature in the compressor and rotor temperature vs it's limit</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px;white-space:nowrap'><b>Compressor</b></td><td style='border:1px solid #888;padding:3px 6px'>Steam pressure inside the compressor.</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px;white-space:nowrap'><b>Water Output</b></td><td style='border:1px solid #888;padding:3px 6px'>Water being sent back to the heaters. Buffered is water still waiting in the stator.</td></tr>",
		"</table>",
		"<ul style='margin:4px 0;padding-left:20px'>",
		"<li>Switch the turbine on. RPM follows the steam flow, there is no target to set.</li>",
		"<li>To shut down: close the regulator, wait for 0 RPM, then switch off.</li>",
		"</ul>",
		"<div style='font-size:15px;font-weight:bold;border-bottom:2px solid #444;margin:14px 0 6px;padding-bottom:2px'>4. Water return</div>",
		"<ul style='margin:4px 0;padding-left:20px'>",
		"<li>The stator condenses used steam and sends the water back to the heaters through the fluid ducts. Keep them connected.</li>",
		"<li>A stock stator returns 90% of the water. When the steam flow drops, add another canister.</li>",
		"</ul>",
		"<div style='border-left:5px solid #b00;background:#f6dcdc;padding:6px 8px;margin:10px 0'><b>DANGER</b><br>Above 90% of maximum RPM the rotor takes damage. At 0% integrity it explodes. Watch the integrity bar and throttle back.</div>",
		"<div style='font-size:15px;font-weight:bold;border-bottom:2px solid #444;margin:14px 0 6px;padding-bottom:2px'>Upgrades</div>",
		"<table style='border-collapse:collapse;width:100%'>",
		"<tr><td style='border:1px solid #888;padding:3px 6px'><b>Compressor</b></td><td style='border:1px solid #888;padding:3px 6px'>More RPM from the same steam</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px'><b>Rotor</b></td><td style='border:1px solid #888;padding:3px 6px'>Higher maximum RPM</td></tr>",
		"<tr><td style='border:1px solid #888;padding:3px 6px'><b>Stator</b></td><td style='border:1px solid #888;padding:3px 6px'>More power per RPM, less water lost</td></tr>",
		"</table>",
		"<div style='margin-top:4px'>With the turbine off: screwdriver the panel open, right-click with a crowbar to pull the part, use the sheets it asks for on it, then put it back and close the panel.</div>",
		"<div style='border-left:5px solid #06c;background:#dce9f6;padding:6px 8px;margin:10px 0'><b>TIP</b><br>Power climbs by 10% for every 15 minutes of continuous running.</div>",
		"</div>",
	)
	return html.Join()

#undef PRESSURE_MAX
#undef MINIMUM_TURBINE_PRESSURE
#undef MIN_STEAM_TEMPERATURE


/// Minimum temperature for plasma combustion
#define MIN_PLASMA_COMBUSTION_TEMP 373 // K (100°C)
/// Energy released by burning one plasma sheet (joules)
#define PLASMA_SHEET_BURN_ENERGY 100000
/// Volume of the water chamber (reagents)
#define HEATER_WATER_VOLUME 1000
/// Temperature at which water boils into steam
#define WATER_BOIL_TEMP 373 // K
/// Plasma consumption rate (sheets/tick, fractional value)
#define PLASMA_SHEET_CONSUMPTION_RATE 0.01 // Slow "burning" of a sheet

// Train heater: burns plasma sheets to turn water into steam
/obj/machinery/plumbing/train_heater
	name = "train plasma heater"
	desc = "A device that burns plasma sheets to boil water into steam, which is then fed into the train's turbine. Insert plasma, connect liquid pipes for the water supply and gas pipes for the steam outlet."
	icon = 'modular_zubbers/icons/fenysha_events/machinery/thermomachine.dmi'
	icon_state = "thermo_base"
	base_icon_state = "thermo_base"
	circuit = /obj/item/circuitboard/machine/train_heater
	can_atmos_pass = ATMOS_PASS_DENSITY
	buffer = HEATER_WATER_VOLUME
	// Steam outlet is REVERSE_DIR(dir)
	dir = NORTH

	/// Whether the heater is active
	var/active = FALSE
	/// Current chamber temperature
	var/temperature = T20C
	/// Target temperature
	var/target_temperature = 500 // K
	/// Internal gas mixture for the steam outlet
	var/datum/gas_mixture/internal_gasmix
	/// Atmos connector for the steam outlet
	var/datum/gas_machine_connector/reversed/steam_output
	/// Plumbing component for the water inlet
	var/datum/component/plumbing/heater_plumbing
	/// Stack of plasma sheets inside
	var/obj/item/stack/sheet/mineral/plasma/plasma_stack
	/// Maximum number of plasma sheets the heater can hold
	var/max_plasma_sheets = 50
	/// Fraction left of the sheet being burned, keeps the stack in whole sheets
	var/burning_sheet = 0

/obj/machinery/plumbing/train_heater/Initialize(mapload)
	. = ..()
	internal_gasmix = new
	internal_gasmix.volume = 500 // For steam

	// Plumbing - water inlet
	heater_plumbing = AddComponent( \
		/datum/component/plumbing/heater_plumbing, \
		ducting_layer = THIRD_DUCT_LAYER, \
	)
	heater_plumbing.enable()

	steam_output = new(loc, src, null, CELL_VOLUME * 0.5)

	air_update_turf(TRUE)
	update_appearance(UPDATE_OVERLAYS)

/obj/machinery/plumbing/train_heater/Destroy()
	QDEL_NULL(internal_gasmix)
	QDEL_NULL(steam_output)
	QDEL_NULL(heater_plumbing)
	if(plasma_stack)
		plasma_stack.forceMove(loc)
		plasma_stack = null
	return ..()

/obj/machinery/plumbing/train_heater/examine(mob/user)
	. = ..()
	if(plasma_stack)
		. += span_notice("Inside are [plasma_stack.amount] sheets.")
	else
		. += span_notice("No plasma sheets loaded. Insert fuel to operate.")
	. += span_notice("The device is [active ? "active" : "off"].")
	. += span_notice("The thermostat reads: [round(temperature, 1)] K ([round(temperature - T0C, 1)]°C).")
	. += span_notice("Steam output is [steam_output.gas_connector?.airs[1]?.total_moles() || 0] moles.")


/obj/machinery/plumbing/train_heater/attackby(obj/item/item, mob/user, params)
	if(istype(item, /obj/item/stack/sheet/mineral/plasma))
		var/obj/item/stack/sheet/mineral/plasma/incoming = item
		if(QDELETED(plasma_stack))
			plasma_stack = null
		var/current_amount = plasma_stack?.amount || 0
		var/free_space = max_plasma_sheets - current_amount
		if(free_space <= 0)
			balloon_alert(user, "heater full!")
			return TRUE

		var/to_load = min(incoming.amount, free_space)
		if(plasma_stack)
			plasma_stack.add(to_load)
			incoming.use(to_load)
			balloon_alert(user, "loaded [to_load] sheet\s ([plasma_stack.amount]/[max_plasma_sheets])")
		else if(to_load >= incoming.amount)
			if(!user.transferItemToLoc(incoming, src))
				return TRUE
			plasma_stack = incoming
			balloon_alert(user, "loaded [plasma_stack.amount] sheet\s ([plasma_stack.amount]/[max_plasma_sheets])")
		else
			var/obj/item/stack/sheet/mineral/plasma/loaded = incoming.split_stack(to_load)
			loaded.forceMove(src)
			plasma_stack = loaded
			balloon_alert(user, "loaded [to_load] sheet\s ([plasma_stack.amount]/[max_plasma_sheets])")

		update_appearance(UPDATE_OVERLAYS)
		return TRUE
	return ..()


/obj/machinery/plumbing/train_heater/attack_hand(mob/living/user, list/modifiers)
	toggle_active(user)
	return TRUE


/obj/machinery/plumbing/train_heater/proc/toggle_active(mob/user)
	if(!anchored)
		balloon_alert(user, "anchor first!")
		return
	active = !active
	if(!active)
		balloon_alert(user, "turned off")
	else
		begin_processing()
		var/missing = missing_to_run()
		balloon_alert(user, missing ? "on, [missing]" : "activated")
	update_appearance(UPDATE_OVERLAYS)

/obj/machinery/plumbing/train_heater/proc/missing_to_run()
	if(!anchored)
		return "not anchored!"
	if(!powered(ignore_use_power = TRUE))
		return "no power!"
	if(burning_sheet <= 0 && (QDELETED(plasma_stack) || plasma_stack.amount <= 0))
		return "no plasma fuel!"
	if(!reagents.has_reagent(/datum/reagent/water, 10))
		return "no water!"
	return null


/obj/machinery/plumbing/train_heater/process(seconds_per_tick)
	if(QDELETED(plasma_stack))
		plasma_stack = null

	if(!active || missing_to_run())
		temperature = max(temperature - 1 * seconds_per_tick, T20C)
		if(!active && temperature <= T20C)
			end_processing()
		return

	var/plasma_consumed = PLASMA_SHEET_CONSUMPTION_RATE * seconds_per_tick
	if(burning_sheet < plasma_consumed && plasma_stack?.use(1))
		burning_sheet += 1
		if(QDELETED(plasma_stack))
			plasma_stack = null
	plasma_consumed = min(plasma_consumed, burning_sheet)
	burning_sheet -= plasma_consumed
	var/energy_generated = plasma_consumed * PLASMA_SHEET_BURN_ENERGY

	if(temperature < target_temperature)
		temperature += 5 * energy_generated * seconds_per_tick

	if(temperature < MIN_PLASMA_COMBUSTION_TEMP)
		return

	if(reagents.has_reagent(/datum/reagent/water, 10) && temperature >= WATER_BOIL_TEMP)
		var/water_boiled = min(reagents.get_reagent_amount(/datum/reagent/water), 10 * seconds_per_tick)
		reagents.remove_reagent(/datum/reagent/water, water_boiled)

		internal_gasmix.add_gas(/datum/gas/water_vapor)
		internal_gasmix.moles[/datum/gas/water_vapor] += water_boiled * 10
		temperature += energy_generated / (reagents.heat_capacity() + internal_gasmix.heat_capacity()) * seconds_per_tick

		internal_gasmix.temperature = temperature
		var/datum/gas_mixture/steam_mix = steam_output.gas_connector.airs[1]
		if(steam_mix)
			internal_gasmix.pump_gas_to(steam_mix, internal_gasmix.return_pressure())
		Shake(pixelshiftx = 1, pixelshifty = 0, duration = 1 SECONDS)


/datum/component/plumbing/heater_plumbing
	demand_connects = NORTH | SOUTH


/datum/component/plumbing/heater_plumbing/Initialize(ducting_layer)
	. = ..()
	if(!istype(parent, /obj/machinery/plumbing/train_heater))
		return COMPONENT_INCOMPATIBLE


/obj/machinery/computer/train_heater_computer
	name = "train heater control console"
	desc = "A control panel for the plasma heater used to produce steam."
	icon_screen = "heater_comp"
	icon_keyboard = "tech_key"
	var/datum/weakref/heater_ref
	var/mapping_id

// Instruction paper
/obj/item/paper/guides/jobs/atmos/train_heater
	name = "Paper - \"Quick Guide to the Train Heater!\""
	default_raw_text = "<B>How to operate the train's plasma heater</B><BR>\
	- Load plasma sheets as fuel.<BR>\
	- Connect liquid pipes for the water supply.<BR>\
	- Connect gas pipes for the steam outlet.<BR>\
	- Activate the device - the plasma will start burning and the water will turn into steam.<BR>"

#undef MIN_PLASMA_COMBUSTION_TEMP
#undef PLASMA_SHEET_BURN_ENERGY
#undef HEATER_WATER_VOLUME
#undef WATER_BOIL_TEMP
#undef PLASMA_SHEET_CONSUMPTION_RATE
