#define SPECIES_MUTANT_ARCTIC "arctic_mutant"



/obj/projectile/bullet/pellet/bone_fragment
	name = "bone fragment"
	icon = 'modular_zubbers/icons/fenysha_events/projectiles/bone_fragment.dmi'
	icon_state = "bone_fragment"
	damage = 15
	ricochets_max = 3
	ricochet_chance = 40
	ricochet_decay_chance = 1
	ricochet_decay_damage = 0.9
	ricochet_auto_aim_angle = 10
	ricochet_auto_aim_range = 2
	ricochet_incidence_leeway = 0
	embed_falloff_tile = -2
	hit_prone_targets = TRUE
	ignore_range_hit_prone_targets = TRUE
	shrapnel_type = /obj/item/shrapnel/bone_fragment
	embed_type = /datum/embedding/tomahawk

/obj/projectile/bullet/pellet/bone_fragment/can_hit_target(atom/target, direct_target, ignore_loc, cross_failed)
	if(is_khara_creature(target))
		return FALSE
	return ..()

/datum/embedding/tomahawk
	embed_chance = 55
	fall_chance = 2
	jostle_chance = 7
	ignore_throwspeed_threshold = TRUE
	pain_stam_pct = 0.7
	pain_mult = 3
	jostle_pain_mult = 3
	rip_time = 15

/obj/item/shrapnel/bone_fragment
	name = "bone fragment"
	icon_state = "tiny"
	sharpness = NONE


/mob/living/carbon/human/species/arctic_mutant
	race = /datum/species/arctic_mutant


/datum/species/arctic_mutant
	name = "Arctic Mutant"
	id = SPECIES_MUTANT_ARCTIC
	sexes = TRUE
	meat = /obj/item/food/meat/slab/human
	mutanttongue = /obj/item/organ/tongue/arctic_mutant
	inherent_traits = list(
		TRAIT_BLOODY_MESS,
		TRAIT_EASILY_WOUNDED,
		TRAIT_EASYDISMEMBER,
		TRAIT_FAKEDEATH,
		TRAIT_LIMBATTACHMENT,
		TRAIT_LIVERLESS_METABOLISM,
		TRAIT_NOBREATH,
		TRAIT_NODEATH,
		TRAIT_NOCRITDAMAGE,
		TRAIT_NOHUNGER,
		TRAIT_NO_DNA_COPY,
		TRAIT_RADIMMUNE,
		TRAIT_RESISTCOLD,
		TRAIT_RESISTHIGHPRESSURE,
		TRAIT_RESISTLOWPRESSURE,
		TRAIT_TOXIMMUNE,
		TRAIT_NOBLOOD,
		TRAIT_SUCCUMB_OVERRIDE,
		TRAIT_NIGHT_VISION,
	)
	mutantstomach = null
	mutantheart = null
	mutantliver = null
	mutantlungs = null
	inherent_biotypes = MOB_UNDEAD|MOB_HUMANOID
	changesource_flags = MIRROR_BADMIN | WABBAJACK | MIRROR_PRIDE | MIRROR_MAGIC | ERT_SPAWN
	bodytemp_normal = T0C - 100
	bodytemp_heat_damage_limit = FIRE_MINIMUM_TEMPERATURE_TO_EXIST
	bodytemp_cold_damage_limit = MINIMUM_TEMPERATURE_TO_MOVE - 100
	bodypart_overrides = list(
		BODY_ZONE_HEAD = /obj/item/bodypart/head/arctic_mutant,
		BODY_ZONE_CHEST = /obj/item/bodypart/chest/arctic_mutant,
		BODY_ZONE_L_ARM = /obj/item/bodypart/arm/left/arctic_mutant,
		BODY_ZONE_R_ARM = /obj/item/bodypart/arm/right/arctic_mutant,
		BODY_ZONE_L_LEG = /obj/item/bodypart/leg/left/arctic_mutant,
		BODY_ZONE_R_LEG = /obj/item/bodypart/leg/right/arctic_mutant
	)

	var/do_spooks = list(
		'modular_zubbers/sound/fenysha_events/mobs/mutant_spoke_1.ogg',
		'modular_zubbers/sound/fenysha_events/mobs/mutant_spoke_2.ogg',
		'modular_zubbers/sound/fenysha_events/mobs/mutant_spoke_3.ogg',
	)


/obj/item/organ/tongue/arctic_mutant
	name = "mutant tongue"
	desc = "Frozen, pale tongue adapted to cold."
	say_mod = "growls"

/obj/item/bodypart/head/arctic_mutant
	limb_id = SPECIES_MUTANT_ARCTIC
	icon_greyscale = 'modular_zubbers/icons/fenysha_events/mob/arctic_mutant_bodypart.dmi'
	is_dimorphic = FALSE
	head_flags = HEAD_HAIR|HEAD_FACIAL_HAIR|HEAD_DEBRAIN

/obj/item/bodypart/head/arctic_mutant/Initialize(mapload)
	worn_ears_offset = new(
		attached_part = src,
		feature_key = OFFSET_EARS,
		offset_y = list("north" = 1, "south" = 1, "east" = 1, "west" = 1),
	)
	worn_head_offset = new(
		attached_part = src,
		feature_key = OFFSET_HEAD,
		offset_x = list("north" = 1, "south" = 1, "east" = 1, "west" = 1),
	)
	worn_mask_offset = new(
		attached_part = src,
		feature_key = OFFSET_FACEMASK,
		offset_y = list("north" = 1, "south" = 1, "east" = 1, "west" = 1),
	)
	worn_glasses_offset = new(
		attached_part = src,
		feature_key = OFFSET_GLASSES,
		offset_y = list("north" = 1, "south" = 1, "east" = 1, "west" = 1),
	)
	worn_face_offset = new(
		attached_part = src,
		feature_key = OFFSET_FACE,
		offset_y = list("north" = 1, "south" = 1, "east" = 1, "west" = 1),
	)
	return ..()

/obj/item/bodypart/chest/arctic_mutant
	limb_id = SPECIES_MUTANT_ARCTIC
	icon_greyscale = 'modular_zubbers/icons/fenysha_events/mob/arctic_mutant_bodypart.dmi'

	is_dimorphic = FALSE
	bodypart_traits = list(TRAIT_NO_UNDERWEAR)

/obj/item/bodypart/chest/arctic_mutant/Initialize(mapload)
	worn_neck_offset = new(
		attached_part = src,
		feature_key = OFFSET_NECK,
		offset_y = list("north" = 1, "south" = 1, "east" = 1, "west" = 1),
	)
	return ..()

/obj/item/bodypart/arm/left/arctic_mutant
	limb_id = SPECIES_MUTANT_ARCTIC
	icon_greyscale = 'modular_zubbers/icons/fenysha_events/mob/arctic_mutant_bodypart.dmi'


/obj/item/bodypart/arm/right/arctic_mutant
	limb_id = SPECIES_MUTANT_ARCTIC
	icon_greyscale = 'modular_zubbers/icons/fenysha_events/mob/arctic_mutant_bodypart.dmi'


/obj/item/bodypart/leg/left/arctic_mutant
	limb_id = SPECIES_MUTANT_ARCTIC
	icon_greyscale = 'modular_zubbers/icons/fenysha_events/mob/arctic_mutant_bodypart.dmi'


/obj/item/bodypart/leg/right/arctic_mutant
	limb_id = SPECIES_MUTANT_ARCTIC
	icon_greyscale = 'modular_zubbers/icons/fenysha_events/mob/arctic_mutant_bodypart.dmi'


/mob/living/basic/arctic_mutant
	name = "Arctic Mutant"
	desc = "A pale, cold-adapted horror from the depths of Zvezda caves."
	icon = 'icons/mob/simple/simple_human.dmi'
	mob_biotypes = MOB_ORGANIC|MOB_HUMANOID
	sentience_type = SENTIENCE_HUMANOID
	maxHealth = 150
	health = 150
	max_stamina_slowdown = 4
	melee_damage_lower = 15
	melee_damage_upper = 25
	attack_verb_continuous = "claws"
	attack_verb_simple = "claw"
	attack_sound = 'modular_zubbers/sound/fenysha_events/mobs/mutant_spoke_3.ogg'
	attack_vis_effect = ATTACK_EFFECT_CLAW
	combat_mode = TRUE
	speed = 1
	status_flags = CANPUSH | CANSTUN
	death_message = "collapses into frozen remains!"
	unsuitable_atmos_damage = 0
	unsuitable_cold_damage = 0
	faction = list(FACTION_HOSTILE)
	basic_mob_flags = DEL_ON_DEATH|FLAMMABLE_MOB
	ai_controller = /datum/ai_controller/basic_controller/arctic_mutant



	var/outfit = null
	var/r_hand = null
	var/l_hand = null

	var/datum/looping_sound/mutant_breath/breath_loop

/mob/living/basic/arctic_mutant/Initialize(mapload)
	. = ..()
	apply_dynamic_human_appearance(src, outfit, /datum/species/arctic_mutant, bloody_slots = ITEM_SLOT_OCLOTHING, r_hand = r_hand, l_hand = l_hand)
	AddElement(/datum/element/death_drops, /obj/effect/decal/remains/human)
	AddElement(/datum/element/footstep, FOOTSTEP_MOB_CLAW)
	AddElement(/datum/element/prevent_attacking_of_types, GLOB.typecache_general_bad_hostile_attack_targets, "this tastes awful!")
	AddComponent(/datum/component/health_scaling_effects, min_health_slowdown = 1.5)

	breath_loop = new(src, TRUE)


/mob/living/basic/arctic_mutant/death(gibbed)
	breath_loop.stop()
	. = ..()

/mob/living/basic/arctic_mutant/Destroy()
	. = ..()
	qdel(breath_loop)


/mob/living/basic/arctic_mutant/take_control(mob/user)
	color = COLOR_RED
	maxHealth = 250
	name = "Evolved [initial(name)]"
	AddComponent(/datum/component/regenerator, regeneration_delay = 15 SECONDS, brute_per_second = 3)
	AddComponent(/datum/component/seethrough_mob)
	lighting_cutoff_red = 22
	lighting_cutoff_green = 5
	lighting_cutoff_blue = 5
	ADD_TRAIT(src, TRAIT_NIGHT_VISION, INNATE_TRAIT)
	update_sight()
	transform.Scale(1.3, 1.3)
	add_movespeed_modifier(/datum/movespeed_modifier/arctic_mutant_player, TRUE)
	grant_actions_by_list(list(/datum/action/cooldown/mob_cooldown/boss_charge/cheap))

/datum/movespeed_modifier/arctic_mutant_player
	multiplicative_slowdown = -0.5


/mob/living/basic/arctic_mutant/light
	name = "Arctic Mutant"
	desc = "A bare, feral mutant from the ice caves."
	outfit = /datum/outfit/arctic_survivor
	r_hand = /obj/item/knife/combat/bone
	l_hand = /obj/item/flashlight/lantern/on

	light_power = 2
	light_on = TRUE
	light_range = 3

/mob/living/basic/arctic_mutant/naked
	name = "Arctic Mutant"
	desc = "A bare, feral mutant from the ice caves."
	maxHealth = 70
	health = 70
	outfit = null
	r_hand = null
	l_hand = null

/mob/living/basic/arctic_mutant/armored
	name = "Armored Arctic Mutant"
	desc = "A mutant clad in makeshift armor, tougher in the cold."
	outfit = /datum/outfit/arctic_armored
	maxHealth = 200
	health = 200
	speed = 2
	r_hand = /obj/item/fireaxe/boneaxe
	l_hand = null

/mob/living/basic/arctic_mutant/spearman
	name = "Spear Arctic Mutant"
	desc = "A mutant armed with a crude spear, hunting in the shadows."
	outfit = /datum/outfit/arctic_spear
	melee_damage_lower = 25
	melee_damage_upper = 15
	r_hand = /obj/item/spear/bonespear
	l_hand = null

/datum/outfit/arctic_survivor
	name = "Arctic Survivor Corpse"
	head = /obj/item/clothing/head/helmet/skull
	gloves = /obj/item/clothing/gloves/bracer


/datum/outfit/arctic_armored
	name = "Armored Arctic Mutant"
	head = /obj/item/clothing/head/helmet/skull
	suit = /obj/item/clothing/suit/armor/bone
	gloves = /obj/item/clothing/gloves/bracer

/datum/outfit/arctic_spear
	name = "Spear Arctic Mutant"
	head = /obj/item/clothing/head/helmet/skull
	gloves = /obj/item/clothing/gloves/bracer

#define BB_TEMP_TARGET "bb_temp_target"
#define BB_GROUP_LEADER "bb_formation_leader"

#undef BB_TEMP_TARGET
#undef BB_GROUP_LEADER

/datum/ai_controller/basic_controller/arctic_mutant
	blackboard = list(
		BB_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
	)
	ai_movement = /datum/ai_movement/basic_avoidance
	behavior_tree_json = "code/datums/ai/basic_mobs/simple_hostile_obstacles.bt.json"

/obj/effect/mob_spawn/ghost_role/human/arctic_mutant
	name = "arctic mutant pod"
	desc = "A frozen pod containing a dormant mutant. Ghosts can enter to play as it."
	icon_state = "cryostasis_pod"
	mob_species = /datum/species/arctic_mutant
	mob_name = "Arctic Mutant"
	you_are_text = "You are an arctic mutant awakened from cryosleep."
	flavour_text = "Survive in the caves of Zvezda, hunt intruders."
	outfit = /datum/outfit/arctic_survivor


/obj/effect/mob_spawn/ghost_role/human/arctic_mutant/special(mob/living/carbon/human/new_spawn)
	. = ..()
	new_spawn.fully_replace_character_name(null,"Arctic Mutant")

/obj/effect/mob_spawn/ghost_role/human/arctic_mutant/naked
	outfit = null

/obj/effect/mob_spawn/ghost_role/human/arctic_mutant/armored
	outfit = /datum/outfit/arctic_armored

/obj/effect/mob_spawn/ghost_role/human/arctic_mutant/spearman
	outfit = /datum/outfit/arctic_spear


/obj/effect/spawner/random/arctic_mutant
	name = "arctic mutant spawner"
	icon = 'icons/effects/landmarks_static.dmi'
	icon_state = "x3"
	spawn_loot_count = 4
	loot = list(
		/mob/living/basic/arctic_mutant/light = 2,
		/mob/living/basic/arctic_mutant/naked = 3,
		/mob/living/basic/arctic_mutant/armored = 1,
		/mob/living/basic/arctic_mutant/spearman = 1,
	)

#undef SPECIES_MUTANT_ARCTIC

/datum/looping_sound/mutant_breath
	mid_sounds = list(
		'modular_zubbers/sound/fenysha_events/mobs/mutant_idel_1.ogg' = 1,
		'modular_zubbers/sound/fenysha_events/mobs/mutant_idel_2.ogg' = 1,,

	)
	mid_length = 1 SECONDS
	volume = 10
	falloff_exponent = 2



#define MUTANT_BOSS_CHARGE_COOLDOWN (7 SECONDS)
#define MUTANT_BOSS_TENTACLE_COOLDOWN (12 SECONDS)
#define MUTANT_BOSS_BONE_COOLDOWN (4 SECONDS)
#define MUTANT_BOSS_LEAP_COOLDOWN (8 SECONDS)
#define MUTANT_BOSS_PASSIVE_HEAL 3

#define MUTANT_ABILITY_CHARGE "bb_boss_charge"
#define MUTANT_ABILITY_TENTACLE "bb_boss_tentacle"
#define MUTANT_ABILITY_LEAP "bb_boss_leap"
#define MUTANT_ABILITY_BONE "bb_boss_bone"

/obj/effect/temp_visual/telegraphing/boss_hit
	duration = 5

/obj/effect/temp_visual/telegraphing/boss_hit/aoe
	duration = 10
	icon = 'icons/mob/telegraphing/telegraph_96x96.dmi'
	icon_state = "target_largebox"
	pixel_x = -32
	pixel_y = -32

/mob/living/basic/corrupted_mutant_boss
	name = "corrupted mutant boss"
	real_name = "corrupted mutant boss"
	desc = "A massive, horrifying mutant leader. It commands lesser mutants and unleashes devastating attacks."
	icon = 'modular_zubbers/icons/fenysha_events/mob/128x128.dmi'
	icon_state = "corrupted_boss"
	icon_living = "corrupted_boss"
	icon_dead = "corrupted_boss"
	mob_biotypes = MOB_ORGANIC
	speed = 1
	maxHealth = 1500
	health = 1500
	environment_smash = ENVIRONMENT_SMASH_STRUCTURES
	armour_penetration = 50
	melee_damage_lower = 30
	melee_damage_upper = 45
	attack_verb_continuous = "smashes"
	attack_verb_simple = "smash"
	attack_sound = 'sound/effects/blob/blobattack.ogg'
	gold_core_spawnable = FALSE
	base_pixel_x = -52
	pixel_x = -52
	faction = list(FACTION_HOSTILE)

	var/playstyle_string = span_infoplain("<b><font size=3 color='red'>We are the Corrupted Mutant Boss!</font> We are extremely powerful with multiple abilities: charge, tentacles, bone shards, and leap. Use them wisely via action buttons. We regenerate health over time but watch our health!</b>")
	var/projectile_evade_cooldown = 3.5 SECONDS
	var/evade_steps = 3
	var/can_chance_stage = FALSE
	var/evade_chance = 50
	var/stage = 1
	var/drop
	var/list/innate_actions = list(
		/datum/action/cooldown/mob_cooldown/boss_charge = MUTANT_ABILITY_CHARGE,
		/datum/action/cooldown/mob_cooldown/boss_tentacle = MUTANT_ABILITY_TENTACLE,
		/datum/action/cooldown/mob_cooldown/boss_bone_shard = MUTANT_ABILITY_BONE,
		/datum/action/cooldown/mob_cooldown/boss_leap = MUTANT_ABILITY_BONE,
	)

	ai_controller = /datum/ai_controller/basic_controller/corrupted_mutant_boss
	COOLDOWN_DECLARE(projectile_evade)
	COOLDOWN_DECLARE(black_cd)


/mob/living/basic/corrupted_mutant_boss/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/regenerator, regeneration_delay = 10 SECONDS, brute_per_second = MUTANT_BOSS_PASSIVE_HEAL)
	if(length(innate_actions))
		grant_actions_by_list(innate_actions)
	add_traits(list(TRAIT_NO_TELEPORT, TRAIT_MARTIAL_ARTS_IMMUNE, TRAIT_LAVA_IMMUNE,TRAIT_ASHSTORM_IMMUNE, TRAIT_NO_FLOATING_ANIM), MEGAFAUNA_TRAIT)
	AddComponent(/datum/component/seethrough_mob)
	AddElement(/datum/element/simple_flying)
	if(drop)
		AddElement(/datum/element/death_drops, drop)

/mob/living/basic/corrupted_mutant_boss/Life()
	. = ..()
	if(stage >= 4 && COOLDOWN_FINISHED(src, black_cd))
		new /obj/effect/temp_visual/decoy/fading(loc, src)


/mob/living/basic/corrupted_mutant_boss/death()
	. = ..()
	visible_message(span_warning("[src] lets out a final roar and collapses!"))
	playsound(src, 'modular_zubbers/sound/fenysha_events/mobs/mutant_boss_death.ogg', 40, TRUE)


/mob/living/basic/corrupted_mutant_boss/bullet_act(obj/projectile/proj, def_zone, piercing_hit, blocked)
	if(!prob(evade_chance))
		return ..()
	if(!COOLDOWN_FINISHED(src, projectile_evade) || stat == DEAD)
		return ..()
	var/evade_dir = angle2dir(proj.dir)

	if(proj.dir & (proj.dir - 1))
		evade_dir = prob(50) ? turn(proj.dir, 90) : turn(proj.dir, -90)
	else
		evade_dir = prob(50) ? turn(proj.dir, 90) : turn(proj.dir, -90)

	INVOKE_ASYNC(src, PROC_REF(do_strafe_evade), evade_dir)
	return BULLET_ACT_FORCE_PIERCE

/mob/living/basic/corrupted_mutant_boss/proc/do_strafe_evade(move_dir)
	COOLDOWN_START(src, projectile_evade, projectile_evade_cooldown)
	visible_message(span_warning("[src] straifes!"))
	playsound(src, 'modular_zubbers/sound/fenysha_events/mobs/mutant_boss_hit.ogg', 40, TRUE)

	var/step_count = 0
	while(step_count <= evade_steps)
		var/turf/next_turf = get_step(src, move_dir)
		if(!next_turf || next_turf.density || next_turf.is_blocked_turf(TRUE))
			move_dir = turn(move_dir, 180)
			next_turf = get_step(src, move_dir)
			if(!next_turf || next_turf.density || next_turf.is_blocked_turf(TRUE))
				break
		new /obj/effect/temp_visual/decoy/fading/halfsecond(loc, src)
		forceMove(next_turf)
		step_count++
		CHECK_TICK
		sleep(0.1)
	new /obj/effect/temp_visual/decoy/fading/halfsecond(loc, src)
	playsound(src, 'sound/effects/bang.ogg', 50, TRUE, -1)

/mob/living/basic/corrupted_mutant_boss/apply_damage(damage, damagetype, def_zone, blocked, forced, spread_damage, wound_bonus, exposed_wound_bonus, sharpness, attack_direction, attacking_item, wound_clothing)
	. = ..()
	if(!can_chance_stage)
		return

	var/health_percentage = health / maxHealth

	var/target_stage = stage
	if(health_percentage <= 0.11)
		target_stage = 4
	else if(health_percentage <= 0.41)
		target_stage = 3
	else if(health_percentage <= 0.71)
		target_stage = 2

	if(target_stage > stage)
		update_stage(target_stage)

/mob/living/basic/corrupted_mutant_boss/proc/update_stage(new_stage)
	switch(new_stage)
		if(2)
			grant_actions_by_list(list(/datum/action/cooldown/mob_cooldown/boss_bone_shard_wave = null))
			visible_message(span_userdanger("[src] lets out a frenzied shriek - it is enraged!"))
			playsound(src, 'modular_zubbers/sound/fenysha_events/mobs/mutant_boss_death.ogg', 60, TRUE)
			Shake()
		if(3)
			heal_overall_damage(300)
			visible_message(span_userdanger("[src] lets out a frenzied shriek - it is enraged!"))
			grant_actions_by_list(list(/datum/action/cooldown/mob_cooldown/crushing_charge = null))
			speed = speed - 0.3
			playsound(src, 'modular_zubbers/sound/fenysha_events/mobs/mutant_boss_death.ogg', 80, TRUE)
			projectile_evade_cooldown *= 0.7
			evade_chance = 65
			Shake()
		if(4)
			heal_overall_damage(300)
			visible_message(span_userdanger("[src] lets out a frenzied shriek - it screams in rage!"))
			grant_actions_by_list(list(/datum/action/cooldown/mob_cooldown/crush_wave = null))
			speed = speed - 0.7
			animate(src, color = COLOR_BUBBLEGUM_RED, time = 3 SECONDS)
			playsound(src, 'modular_zubbers/sound/fenysha_events/mobs/mutant_boss_death.ogg', 100, TRUE)
			projectile_evade_cooldown *= 0.5
			evade_chance = 85
			Shake()
			for(var/datum/action/cooldown/action in actions)
				action.cooldown_time *= 0.5
		else
			speed = initial(speed)
			color = initial(color)
			projectile_evade_cooldown = initial(projectile_evade_cooldown)
			evade_chance = initial(evade_chance)
			for(var/datum/action/cooldown/action in actions)
				action.cooldown_time = initial(action.cooldown_time)

	stage = new_stage

/mob/living/basic/corrupted_mutant_boss/real
	drop = list(/obj/item/keycard/important/hypothermia/ship_control_key, /obj/item/storage/belt/utility/chief/full)
	maxHealth = 1800
	health = 1800

/mob/living/basic/corrupted_mutant_boss/all_bilities
	innate_actions = list(
		/datum/action/cooldown/mob_cooldown/boss_charge = MUTANT_ABILITY_CHARGE,
		/datum/action/cooldown/mob_cooldown/boss_tentacle = MUTANT_ABILITY_TENTACLE,
		/datum/action/cooldown/mob_cooldown/boss_bone_shard = MUTANT_ABILITY_BONE,
		/datum/action/cooldown/mob_cooldown/boss_leap = MUTANT_ABILITY_BONE,
		/datum/action/cooldown/mob_cooldown/boss_bone_shard_wave = null,
		/datum/action/cooldown/mob_cooldown/crush_wave = null,
		/datum/action/cooldown/mob_cooldown/crushing_charge = null,
	)

/mob/living/basic/arctic_crusher_mutant
	name = "Scorpion mutant"
	real_name = "Scorpion mutant"
	desc = "A massive mutant that looks like a giant scorpion from a distance. A repulsive abomination."
	icon = 'modular_zubbers/icons/fenysha_events/mob/128x128.dmi'
	icon_state = "scorpion"
	icon_living = "scorpion"
	icon_dead = "scorpion"
	mob_biotypes = MOB_ORGANIC
	speed = 1
	maxHealth = 700
	health = 700
	environment_smash = ENVIRONMENT_SMASH_STRUCTURES
	armour_penetration = 50
	melee_damage_lower = 30
	melee_damage_upper = 30
	attack_verb_continuous = "smashes"
	attack_verb_simple = "smash"
	attack_sound = 'sound/effects/blob/blobattack.ogg'
	gold_core_spawnable = FALSE
	base_pixel_x = -44
	pixel_x = -44
	lighting_cutoff_red = 22
	lighting_cutoff_green = 5
	lighting_cutoff_blue = 5

	var/list/innate_actions = list(
		/datum/action/cooldown/mob_cooldown/crush_wave = null,
		/datum/action/cooldown/mob_cooldown/crushing_charge = null,
	)

	ai_controller = null
	faction = list(FACTION_HOSTILE)

/mob/living/basic/arctic_crusher_mutant/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/regenerator, regeneration_delay = 20 SECONDS, brute_per_second = 5)
	if(length(innate_actions))
		grant_actions_by_list(innate_actions)
	add_traits(list(TRAIT_NO_TELEPORT, TRAIT_MARTIAL_ARTS_IMMUNE, TRAIT_LAVA_IMMUNE,TRAIT_ASHSTORM_IMMUNE, TRAIT_NO_FLOATING_ANIM), MEGAFAUNA_TRAIT)
	AddComponent(/datum/component/seethrough_mob)


/datum/action/cooldown/mob_cooldown/boss_charge/cheap
	max_range = 5
	charge_sound = 'modular_zubbers/sound/fenysha_events/mobs/mutant_spoke_2.ogg'
	charge_delay = 1 SECONDS


/datum/action/cooldown/mob_cooldown/boss_tentacle
	name = "Tentacle Grasp"
	desc = "Unleash tentacles that grasp nearby players, pull them to you, deal damage, and knock them away."
	button_icon = 'icons/mob/simple/lavaland/lavaland_monsters.dmi'
	button_icon_state = "goliath_tentacle_wiggle"
	background_icon_state = "bg_demon"
	overlay_icon_state = "bg_demon_border"
	click_to_activate = FALSE
	cooldown_time = MUTANT_BOSS_TENTACLE_COOLDOWN
	melee_cooldown_time = 0
	shared_cooldown = NONE
	var/tentacle_range = 5
	var/pull_delay = 1 SECONDS
	var/grasp_delay = 1 SECONDS
	var/use_sound = 'modular_zubbers/sound/fenysha_events/mobs/mutant_boss_attack_02.ogg'

/datum/action/cooldown/mob_cooldown/boss_tentacle/Activate(atom/target)
	INVOKE_ASYNC(src, PROC_REF(do_grasp))
	StartCooldown()
	return TRUE

/datum/action/cooldown/mob_cooldown/boss_tentacle/proc/do_grasp()
	owner.visible_message(span_danger("[owner] unleashes grasping tentacles around itself!"))
	var/list/targets = list()
	for(var/mob/living/L in oview(tentacle_range, owner))
		if(L == owner || L.stat == DEAD || !isliving(L))
			continue
		targets += L
		new /obj/effect/temp_visual/telegraphing/boss_hit(get_turf(L))
	if(!do_after(owner, grasp_delay, owner))
		owner.balloon_alert(owner, "interrupted!")
		return
	for(var/mob/living/L in targets)
		if(!L)
			continue
		var/turf/original_turf = get_turf(L)
		if(use_sound)
			playsound(owner, use_sound, 50, TRUE)
		addtimer(CALLBACK(src, PROC_REF(pull_target), L, original_turf), pull_delay)
		addtimer(CALLBACK(src, PROC_REF(aoe_effect)), pull_delay + 1 SECONDS)

/datum/action/cooldown/mob_cooldown/boss_tentacle/proc/aoe_effect()
	playsound(owner, 'sound/effects/blob/blobattack.ogg', 100, TRUE)
	new /obj/effect/temp_visual/telegraphing/boss_hit/aoe(get_turf(owner))
	sleep(1 SECONDS)
	CHECK_TICK
	new /obj/effect/temp_visual/explosion/fast(get_turf(owner))
	for(var/mob/living/L in orange(1, owner))
		if(L == owner)
			continue
		L.throw_at(get_edge_target_turf(owner, pick(GLOB.cardinals)), 3, 2, owner)
		L.take_bodypart_damage(20, 5)

/datum/action/cooldown/mob_cooldown/boss_tentacle/proc/pull_target(mob/living/target, turf/original_turf)
	if(!target || target.stat == DEAD)
		return
	if(!get_dist(owner, target) > tentacle_range)
		return
	if(get_turf(target) != original_turf)
		return
	if(target.check_block(owner, armour_penetration = 50) == SUCCESSFUL_BLOCK)
		return
	owner.Beam(target, icon_state = "tentacle", time = 5, override_origin_pixel_x = 0)
	sleep(5)
	CHECK_TICK
	target.Knockdown(3 SECONDS)
	target.throw_at(owner, speed = 3, range = get_dist(owner, target), force = TRUE)
	target.take_bodypart_damage(20, 5)
	owner.visible_message(span_danger("[owner] slams [target] and knocks them away!"))



/datum/action/cooldown/mob_cooldown/boss_bone_shard
	name = "Hurl Bone Shards"
	desc = "Hurl a barrage of bone shards at a targeted location after a delay."
	button_icon = 'icons/mob/simple/lavaland/lavaland_monsters.dmi'
	button_icon_state = "legion_turret"
	background_icon_state = "bg_alien"
	overlay_icon_state = "bg_alien_border"
	click_to_activate = TRUE
	cooldown_time = MUTANT_BOSS_BONE_COOLDOWN
	melee_cooldown_time = 0
	shared_cooldown = NONE
	var/max_range = 15
	var/shard_delay = 4
	var/shard_sound = 'sound/effects/splat.ogg'

/datum/action/cooldown/mob_cooldown/boss_bone_shard/PreActivate(atom/target)
	target = get_turf(target)
	if (get_dist(owner, target) > max_range)
		return FALSE
	return ..()

/datum/action/cooldown/mob_cooldown/boss_bone_shard/Activate(atom/target)
	INVOKE_ASYNC(src, PROC_REF(do_hurl), get_turf(target))
	StartCooldown()
	return TRUE

/datum/action/cooldown/mob_cooldown/boss_bone_shard/proc/do_hurl(turf/target)
	owner.visible_message(span_danger("[owner] prepares to hurl bone shards at [target]!"))
	new /obj/effect/temp_visual/telegraphing/boss_hit(target)
	sleep(shard_delay)
	owner.visible_message(span_danger("[owner] hurls bone shards!"))
	if(shard_sound)
		playsound(owner, shard_sound, 50, TRUE)
	var/turf/owner_turf = get_turf(owner)
	for(var/i = 1 to 5)
		owner_turf.fire_projectile(/obj/projectile/bullet/pellet/bone_fragment, target, firer = owner)
		sleep(0.1 SECONDS)


/datum/action/cooldown/mob_cooldown/boss_leap
	name = "Leap"
	desc = "Leap towards a targeted location after a delay, dealing AOE damage on landing."
	background_icon_state = "bg_alien"
	overlay_icon_state = "bg_alien_border"
	click_to_activate = TRUE
	cooldown_time = MUTANT_BOSS_LEAP_COOLDOWN
	melee_cooldown_time = 0
	shared_cooldown = NONE
	var/max_range = 10
	var/leap_delay = 1 SECONDS
	var/leap_sound = 'modular_zubbers/sound/fenysha_events/mobs/mutant_boss_attack_03.ogg'

/datum/action/cooldown/mob_cooldown/boss_leap/PreActivate(atom/target)
	target = get_turf(target)
	if (get_dist(owner, target) > max_range)
		return FALSE
	return ..()

/datum/action/cooldown/mob_cooldown/boss_leap/Activate(atom/target)
	INVOKE_ASYNC(src, PROC_REF(do_leap), get_turf(target))
	StartCooldown()
	return TRUE

/datum/action/cooldown/mob_cooldown/boss_leap/proc/do_leap(turf/target)
	owner.visible_message(span_danger("[owner] prepares to leap towards [target]!"))
	new /obj/effect/temp_visual/telegraphing/boss_hit/aoe(target)
	if(!do_after(owner, leap_delay, owner))
		owner.balloon_alert(owner, "interrupted!")
		return
	if(leap_sound)
		playsound(owner, leap_sound, 50, TRUE)
	owner.throw_at(target, get_dist(owner, target), 3, owner, spin = FALSE)
	addtimer(CALLBACK(src, PROC_REF(leap_land), target), 1)

/datum/action/cooldown/mob_cooldown/boss_leap/proc/leap_land(atom/target)
	var/turf/land_turf = get_turf(owner)
	new /obj/effect/temp_visual/explosion(land_turf)
	playsound(land_turf, 'sound/effects/meteorimpact.ogg', 100, TRUE)
	for(var/mob/living/L in range(1, land_turf))
		if(L == owner)
			continue
		L.throw_at(get_edge_target_turf(owner, pick(GLOB.cardinals)), 3, 2, owner)
		L.take_bodypart_damage(30, 10)
		L.Knockdown(3 SECONDS)
		shake_camera(L)

/datum/action/cooldown/mob_cooldown/crush_wave
	name = "Crush wave"
	desc = "Create crush wave to target location."
	background_icon_state = "bg_alien"
	overlay_icon_state = "bg_alien_border"
	click_to_activate = TRUE
	cooldown_time = 10 SECONDS
	melee_cooldown_time = 0
	shared_cooldown = NONE

	var/max_range = 15
	var/warning_time = 0.5 SECONDS
	var/step_delay = 0.2 SECONDS
	var/damage_amount = 25
	var/knockdown_time = 3 SECONDS
	var/throw_distance = 4

/datum/action/cooldown/mob_cooldown/crush_wave/PreActivate(atom/target)
	target = get_turf(target)
	if(get_dist(owner, target) > max_range || get_dist(owner, target) < 3)
		return FALSE
	return ..()

/datum/action/cooldown/mob_cooldown/crush_wave/Activate(atom/target)
	INVOKE_ASYNC(src, PROC_REF(do_crush_wave), target)
	StartCooldown()
	return TRUE

/datum/action/cooldown/mob_cooldown/crush_wave/proc/do_crush_wave(turf/target)
	var/main_dir = get_dir(owner, target)
	owner.setDir(main_dir)

	owner.visible_message(
		span_danger("[owner] rears up and prepares a crushing wave towards [target]!"),
		span_userdanger("You prepare a crushing wave!")
	)

	var/list/path = get_line(get_turf(owner), target)

	var/list/perp_dirs
	if(main_dir & (NORTH|SOUTH))
		perp_dirs = list(EAST, WEST)
	else
		perp_dirs = list(NORTH, SOUTH)

	var/list/wave_path = list()
	for(var/turf/T in path)
		wave_path |= T
		for(var/pdir in perp_dirs)
			var/turf/side = get_step(T, pdir)
			if(side)
				wave_path |= side


	for(var/turf/T in wave_path)
		new /obj/effect/temp_visual/telegraphing/boss_hit(T)

	playsound(owner, 'sound/effects/bang.ogg', 50, TRUE, frequency = 0.9)
	sleep(warning_time)

	playsound(owner, 'sound/effects/bang.ogg', 70, TRUE, frequency = 0.9)
	var/list/affected_mobs = list()

	for(var/i = 2 to length(path))
		sleep(step_delay)

		var/turf/current_center = path[i]
		var/list/current_slice = list(current_center)
		for(var/pdir in perp_dirs)
			var/turf/side = get_step(current_center, pdir)
			if(side)
				current_slice += side
			for(var/turf/T in range(1, side))
				if(T in current_slice)
					continue
				current_slice += T

		for(var/turf/T in current_slice)
			animate(T, pixel_x = rand(-3,3), pixel_y = rand(-3,3), time = 2, easing = JUMP_EASING)
			animate(pixel_x = 0, pixel_y = 0, time = 3)


		var/volume = clamp(85 - (i * 4), 30, 85)
		playsound(current_center, 'sound/effects/bang.ogg', volume, TRUE, frequency = 0.75 + (i * 0.03))


		for(var/mob/living/L in range(1, current_center))
			if(L == owner)
				continue
			if((L in affected_mobs) || L.incorporeal_move)
				continue
			affected_mobs += L

			L.apply_damage(damage_amount, BRUTE, BODY_ZONE_CHEST, wound_bonus = CANT_WOUND)
			L.Knockdown(knockdown_time)
			L.Paralyze(0.5 SECONDS)

			if(!L.anchored)
				var/throw_dir = main_dir || get_dir(current_center, L)
				var/turf/throw_target = get_ranged_target_turf(L, throw_dir, throw_distance)
				L.throw_at(throw_target, throw_distance, 2, src, spin = FALSE)

		CHECK_TICK

/datum/action/cooldown/mob_cooldown/crushing_charge
	name = "Crushing Charge"
	desc = "Slam the ground twice and charge forward, crushing everything in the path."
	button_icon = 'icons/mob/simple/lavaland/lavaland_monsters.dmi'
	button_icon_state = "goliath_baby"
	background_icon_state = "bg_alien"
	overlay_icon_state = "bg_alien_border"
	click_to_activate = TRUE
	cooldown_time = 12 SECONDS
	melee_cooldown_time = 0
	shared_cooldown = NONE

	var/max_range = 10
	var/slam_count = 2
	var/charge_delay = 5
	var/charge_sound = 'modular_zubbers/sound/fenysha_events/mobs/mutant_boss_attack_01.ogg'

/datum/action/cooldown/mob_cooldown/crushing_charge/PreActivate(atom/target)
	target = get_turf(target)
	if(get_dist(owner, target) > max_range)
		return FALSE
	return ..()

/datum/action/cooldown/mob_cooldown/crushing_charge/Activate(atom/target)
	var/dist = get_dist(owner, target) - 1
	if(dist <= 1)
		owner.balloon_alert(owner, "too close!")
		return
	INVOKE_ASYNC(src, PROC_REF(do_crushing_charge), target)
	StartCooldown()
	return TRUE

/datum/action/cooldown/mob_cooldown/crushing_charge/proc/do_crushing_charge(turf/target)
	owner.visible_message(
		span_danger("[owner] slams the ground twice, preparing a devastating charge!"),
		span_userdanger("You slam the ground twice and prepare to charge!")
	)

	for(var/i = 1 to slam_count)
		playsound(owner, 'sound/effects/bang.ogg', 65, TRUE, frequency = 0.85)
		new /obj/effect/temp_visual/telegraphing/boss_hit(owner.loc)

		animate(owner, pixel_y = 6, time = 1.5, easing = BOUNCE_EASING)
		animate(pixel_y = 0, time = 2)

		sleep(0.9 SECONDS)

	if(charge_delay)
		var/main_dir = get_dir(owner, target)
		var/list/path = get_line(get_turf(owner), target)
		var/list/perp_dirs
		if(main_dir & (NORTH|SOUTH))
			perp_dirs = list(EAST, WEST)
		else
			perp_dirs = list(NORTH, SOUTH)

		var/list/wave_path = list()
		for(var/turf/T in path)
			wave_path |= T
			for(var/pdir in perp_dirs)
				var/turf/side = get_step(T, pdir)
				if(side)
					wave_path |= side


		for(var/turf/T in wave_path)
			new /obj/effect/temp_visual/telegraphing/boss_hit(T)
		sleep(charge_delay)

	owner.visible_message(span_danger("[owner] charges forward with crushing force!"))
	if(charge_sound)
		playsound(owner, charge_sound, 45)

	var/dist = get_dist(owner, target) - 1
	var/turf/damage_turf
	for(var/i = 1 to dist)
		if(get_dist(owner, target) <= 1)
			break

		new /obj/effect/temp_visual/decoy/fading/halfsecond(owner.loc, owner)
		var/turf/next_turf = get_step_towards(owner, target)
		owner.setDir(get_dir(owner, next_turf))
		damage_turf = next_turf
		if(next_turf.is_blocked_turf(TRUE, owner) || next_turf == target)
			break
		owner.forceMove(next_turf)
		for(var/mob/living/L in range(1, owner.loc))
			if(L == owner || L.incorporeal_move)
				continue
			L.apply_damage(25, BRUTE, BODY_ZONE_CHEST, wound_bonus = CANT_WOUND)
			L.Knockdown(2 SECONDS)
			L.Paralyze(0.5 SECONDS)

			if(!L.anchored)
				var/dir_to_throw = get_dir(owner, L)
				if(!dir_to_throw) dir_to_throw = pick(GLOB.cardinals)
				var/turf/throw_target = get_ranged_target_turf(L, dir_to_throw, 3)
				L.throw_at(throw_target, 3, 1.8, src, spin = FALSE)
		for(var/turf/T in range(1, owner.loc))
			T.Shake()
		sleep(0.2 SECONDS)
		CHECK_TICK

	for(var/mob/living/L in range(1, target))
		if(get_dist(owner, L) <= 1 && L != owner)
			var/damage = rand(15, 30)
			if(!(L.check_block(owner, damage * 0.5, armour_penetration = 50) == SUCCESSFUL_BLOCK))
				L.take_bodypart_damage(damage * 0.5)
				L.Knockdown(3 SECONDS)
				L.Paralyze(1 SECONDS)
				shake_camera(L, 2, 2)

	for(var/atom/movable/AM in damage_turf.contents)
		if(AM == owner) // Just for sure
			continue
		if(isobj(AM) && AM.uses_integrity)
			AM.take_damage(200, BRUTE, attack_dir = src, armour_penetration = 50)
			AM.Shake()
		if(isliving(AM))
			var/mob/living/living_target = AM
			living_target.apply_damage(50, BRUTE, wound_bonus = 20, sharpness = -100)
			living_target.Knockdown(10 SECONDS)
			living_target.Paralyze(5 SECONDS)
		if(!AM.anchored)
			var/dir_to_throw = get_dir(owner, AM)
			if(!dir_to_throw) dir_to_throw = pick(GLOB.cardinals)
			var/turf/throw_target = get_ranged_target_turf(AM, dir_to_throw, 5)
			AM.throw_at(throw_target, 5, 1.8, src, spin = FALSE)

	playsound(owner, 'sound/effects/blob/blobattack.ogg', 100, TRUE)


#define MIN_TIME_TO_ABILITY (1 SECONDS)

/datum/ai_controller/basic_controller/corrupted_mutant_boss
	blackboard = list(
		BB_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
		BB_TARGET_MINIMUM_STAT = HARD_CRIT,
		BB_ALWAYS_IGNORE_FACTION = TRUE,
		BB_AGGRO_RANGE = 20,
	)
	ai_movement = /datum/ai_movement/basic_avoidance
	behavior_tree_json = "code/datums/ai/basic_mobs/simple_hostile_obstacles.bt.json"


#undef MUTANT_BOSS_CHARGE_COOLDOWN
#undef MUTANT_BOSS_TENTACLE_COOLDOWN
#undef MUTANT_BOSS_BONE_COOLDOWN
#undef MUTANT_BOSS_LEAP_COOLDOWN
#undef MUTANT_BOSS_PASSIVE_HEAL
