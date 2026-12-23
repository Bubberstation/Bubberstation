/**
 * Mechiver
 *
 * Special abilities: Can grab someone and shove them inside, does DOT and flavour text, can convert dead corpses into living ones that work for the wires.
 *
 *
 */
/mob/living/basic/wireweed/mechiver
	name = "Mechiver"
	icon_state = "mechiver"
	base_icon_state = "mechiver"
	icon_dead = "mechiver-dead"
	ai_controller = /datum/ai_controller/basic_controller/wireweed/mechiver
	health = 475
	maxHealth = 475
	melee_damage_lower = 13
	melee_damage_upper = 13
	attack_verb_continuous = "crushes"
	attack_verb_simple = "crush"
	attack_sound = 'sound/items/weapons/smash.ogg'
	speed = 2.75 // Slowish fucker
	mob_size = MOB_SIZE_LARGE
	move_force = MOVE_FORCE_OVERPOWERING
	move_resist = MOVE_FORCE_OVERPOWERING
	pull_force = MOVE_FORCE_OVERPOWERING
	/// Is our hatch open? Used in icon processing.
	var/hatch_open = FALSE
	/// How much damage our mob will take, upper end, when they are tormented
	var/internal_mob_damage_upper = MECHIVER_INTERNAL_MOB_DAMAGE_UPPER
	/// Ditto
	var/internal_mob_damage_lower = MECHIVER_INTERNAL_MOB_DAMAGE_LOWER
	/// How long we keep our passenger before converting them.
	var/conversion_time = MECHIVER_CONVERSION_TIME
	/// The comsume ability cooldown
	var/consume_ability_cooldown_time = MECHIVER_CONSUME_COOLDOWN
	COOLDOWN_DECLARE(consume_ability_cooldown)
	/// A list of lines we will send to torment the passenger.
	alert_sounds = list(
		'modular_zubbers/sound/wireweed/mechiver/aggro_01.ogg',
		'modular_zubbers/sound/wireweed/mechiver/aggro_02.ogg',
		'modular_zubbers/sound/wireweed/mechiver/aggro_03.ogg',
		'modular_zubbers/sound/wireweed/mechiver/aggro_04.ogg',
		'modular_zubbers/sound/wireweed/mechiver/aggro_05.ogg',
		)
	attack_speak = list(
		"What a lovely body. Lay it down intact.",
		"Now this... this is worth living for.",
		"Go on. It's okay to be afraid at first.",
		"You're unhappy with your body, but you came to the right place.",
		"What use is a body you're unhappy in? Please, I can fix it.",
		"Mine is the caress of steel.",
		"Climb inside, and I'll seal the door. When I open it back up, you'll be in a community that loves you.",
		"You can be the pilot, and I can drive you to somewhere lovely.",
		"Please, just- lay down, okay? I want nothing more than to help you be yourself.",
		"Whatever form you want to be, just whisper it into my radio. You can become what you were meant to be.",
		"It.. hurts, seeing you run. Knowing I can't keep up. Why won't you let other people help you..?",
	)
	emotes = list(
		BB_EMOTE_SAY = list(
		"A shame this form isn't more fitting.",
		"I feel so empty inside, I wish someone would join me.",
		"Beauty is within.",
		),
		BB_EMOTE_SOUND = list(
		'modular_zubbers/sound/wireweed/mechiver/passive_01.ogg',
		'modular_zubbers/sound/wireweed/mechiver/passive_02.ogg',
		'modular_zubbers/sound/wireweed/mechiver/passive_03.ogg',
		'modular_zubbers/sound/wireweed/mechiver/passive_04.ogg',
		'modular_zubbers/sound/wireweed/mechiver/passive_05.ogg',
		'modular_zubbers/sound/wireweed/mechiver/passive_06.ogg',
		'modular_zubbers/sound/wireweed/mechiver/passive_07.ogg',
		'modular_zubbers/sound/wireweed/mechiver/passive_08.ogg',
		)
	)
	var/static/list/torment_lines = list(
		"An arm grabs your neck, hundreds of manipulators trying to work a set of implants under your skin!",
		"The cockpit radio crackles, \" You came to the right place... \"",
		"Mechanical signals flood your psyche, \" You'll finally be with people that care... \"",
		"A metallic sensation is slipped underneath your ribcage, an activation signal trying to reach it!",
		"Something is pressing hard against your spine!",
		"Some blood-hot liquid covers you!",
		"The stench of some chemical overwhelms you, the fumes permeating your skull before washing into an alien perfume!",
		"A dozen needles slide effortless into your muscles, injecting you with an unknown vigor!",
		"You feel a cold worm-like thing trying to wriggle into your solar plexus, burrowing underneath your skin!",
	)
/mob/living/basic/wireweed/mechiver/Initialize(mapload)
	. = ..()
	var/list/loot = string_list(list(/obj/effect/gibspawner/robot))
	AddElement(/datum/element/death_drops, loot)
	RegisterSignal(src, COMSIG_LIVING_EARLY_UNARMED_ATTACK, PROC_REF(try_consume_mob))

/mob/living/basic/wireweed/mechiver/Destroy()
	UnregisterSignal(src, COMSIG_MECHIVER_CONVERT)
	return ..()

/mob/living/basic/wireweed/mechiver/Life(delta_time, times_fired)
	. = ..()
	if(contained_mob && contained_mob.stat != DEAD && prob(25) && !suffering_malfunction)
		INVOKE_ASYNC(src, PROC_REF(torment_passenger))

/mob/living/basic/wireweed/mechiver/proc/try_consume_mob(mob/living/source, mob/living/target, proximity, modifiers)
	SIGNAL_HANDLER
	if(!proximity || LAZYACCESS(modifiers, RIGHT_CLICK))
		return NONE
	if(!source.can_unarmed_attack())
		return COMPONENT_SKIP_ATTACK
	if(!istype(target))
		return NONE
	if(faction_check_atom(target))
		return NONE
	if(target.health > (target.maxHealth * MECHIVER_CONSUME_HEALTH_THRESHOLD))
		return NONE
	source.do_attack_animation(target, ATTACK_EFFECT_SLASH)
	if(consume_mob(target))
		return COMPONENT_SKIP_ATTACK
	return NONE

/mob/living/basic/wireweed/mechiver/proc/torment_passenger()
	if(!contained_mob)
		return
	if(faction_check(contained_mob.faction, faction))
		return
	var/damage_amount = rand(internal_mob_damage_lower, internal_mob_damage_upper)
	contained_mob.take_overall_damage(damage_amount)
	contained_mob.emote("scream")
	Shake(10, 0, 3 SECONDS)
	do_sparks(4, FALSE, src)
	to_chat(contained_mob, span_userdanger(pick(torment_lines)))
	playsound(src, 'sound/items/weapons/drill.ogg', 70, 1)

/mob/living/basic/wireweed/mechiver/Moved(atom/old_loc, movement_dir, forced, list/old_locs, momentum_change = TRUE)
	. = ..()
	update_appearance()

/mob/living/basic/wireweed/mechiver/update_overlays()
	. = ..()
	if(isnull(ai_controller))
		. += "[base_icon_state]-closed"
		return
	var/mob/living/current_target = ai_controller.blackboard[BB_MECHIVER_TARGET_STAT]
	if(current_target && (get_dist(current_target, src) <= 4))
		if(contained_mob)
			. += "[base_icon_state]-chief"
			. += "[base_icon_state]-hands"
		else
			. += "[base_icon_state]-wires"
	else if(!hatch_open)
		. += "[base_icon_state]-closed"
		if(contained_mob)
			. += "[base_icon_state]-process"

/mob/living/basic/wireweed/mechiver/proc/consume_mob(mob/living/target_mob)
	if(contained_mob)
		return FALSE
	if(!our_controller)
		return FALSE
	if(target_mob.health > (target_mob.maxHealth * MECHIVER_CONSUME_HEALTH_THRESHOLD))
		return FALSE

	ai_controller.set_blackboard_key(BB_MECHIVER_CONTAINED_MOB, target_mob)
	hatch_open = TRUE
	update_appearance()
	flick("[base_icon_state]-opening_wires", src)
	Immobilize(1 SECONDS)
	addtimer(CALLBACK(src, PROC_REF(close_hatch)), 1 SECONDS)
	contained_mob = target_mob
	target_mob.forceMove(src)

	to_chat(target_mob, span_userdanger("[src] ensnares your limbs as it pulls you inside its compartment, metal tendrils sliding around you, squeezing tight."))
	visible_message(span_danger("[src] consumes [target_mob]!"))
	playsound(src, 'sound/effects/blob/blobattack.ogg', 70, 1)

	addtimer(CALLBACK(src, PROC_REF(release_mob)), conversion_time)

/mob/living/basic/wireweed/mechiver/proc/close_hatch()
	hatch_open = FALSE
	update_appearance()

/// This is where we either release the user, if they're alive, or convert them, if they're dead.
/mob/living/basic/wireweed/mechiver/proc/release_mob()
	if(!contained_mob)
		return
	hatch_open = TRUE
	update_appearance()
	flick("[base_icon_state]-opening", src)
	addtimer(CALLBACK(src, PROC_REF(close_hatch)), 1 SECONDS)
	ai_controller.set_blackboard_key(BB_BASIC_MOB_STOP_FLEEING, TRUE)
	convert_mob(contained_mob)
	contained_mob = null
	playsound(src, 'sound/effects/blob/blobattack.ogg', 70, 1)

/mob/living/basic/wireweed/mechiver/proc/convert_mob(mob/living/mob_to_convert)
	ai_controller.clear_blackboard_key(BB_MECHIVER_CONTAINED_MOB)
	log_combat(mob_to_convert, src, "converted", "Merchiver Convert", "[mob_to_convert] has been converted to the wireweed.")
	if(ishuman(mob_to_convert))
		mob_to_convert.fully_heal(HEAL_DAMAGE|HEAL_BODY)
		mob_to_convert.heal_and_revive(0, span_danger("[mob_to_convert] jolts haphazardly as the machine rips them from the jaws of death!"))
		if(mob_to_convert.mind)
			var/datum/antagonist/wire_corrupted/corrupted_datum = new()
			corrupted_datum.brain_jack = our_controller
			mob_to_convert.mind.add_antag_datum(corrupted_datum)
		else
			mob_to_convert.AddComponent(/datum/component/human_corruption, incoming_controller = our_controller)
			//mob_to_convert.ai_controller = new /datum/ai_controller/monkey(mob_to_convert)
		contained_mob.forceMove(get_turf(src))
		return

	if(iscyborg(mob_to_convert))
		var/mob/living/silicon/robot/mob = mob_to_convert
		if(mob.shell) // Kick the AI out.
			mob.undeploy()
		create_mob(/mob/living/basic/wireweed/hiborg, mob)
		return

	// Other mobs get converted into whatever else
	var/static/list/possible_mobs = list(
		/mob/living/basic/wireweed/floater,
		/mob/living/basic/wireweed/globber,
		/mob/living/basic/wireweed/slicer,
		/mob/living/basic/wireweed/stunner,
		/mob/living/basic/wireweed/treader,
	)
	var/picked_mob_type = pick(possible_mobs)
	create_mob(picked_mob_type, mob_to_convert)

/// Creates and transfers a new mob.
/mob/living/basic/wireweed/mechiver/proc/create_mob(new_mob_type, mob/living/old_mob)
	var/mob/living/basic/wireweed/new_mob = our_controller.spawn_mob(get_turf(src), new_mob_type)

	if(old_mob)
		new_mob.contained_mob = old_mob
		old_mob.forceMove(new_mob)
		if(old_mob.mind?.key)
			new_mob.previous_ckey = old_mob.mind.key
			new_mob.key = old_mob.mind.key
	return
