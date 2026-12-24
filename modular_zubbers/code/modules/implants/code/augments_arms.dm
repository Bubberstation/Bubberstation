//IMPLANTS
/obj/item/organ/cyberimp/arm/toolkit/rope
	name = "climbing hook implant"
	desc = "An implanted grappling hook."

/obj/item/organ/cyberimp/arm/toolkit/rope/get_init_items()
	return list(/obj/item/climbing_hook/implanted)

/obj/item/flashlight/seclite/implant
	name = "implanted seclite"
	desc = "A robust bulb from a seclite installed at the base of your palm. Flex arm and press lens in to toggle."
	icon = 'modular_zubbers/icons/obj/equipment/seclite_implant.dmi'
	icon_state = "mini-light"
	inhand_icon_state = "mini-light"
	lefthand_file = 'modular_zubbers/icons/mob/inhands/seclite_implant_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/seclite_implant_righthand.dmi'
	force = 0

/obj/item/organ/cyberimp/arm/toolkit/seclite
	name = "seclite implant"
	desc = "An implanted model of seclite installed in the palm."

/obj/item/organ/cyberimp/arm/toolkit/seclite/get_init_items()
	return list(/obj/item/flashlight/seclite/implant)

/obj/item/organ/cyberimp/arm/toolkit/penfour
	name = "four color pen implant"
	desc = "A cybernetic fingertip replacement containing a four color pen."

/obj/item/organ/cyberimp/arm/toolkit/penfour/get_init_items()
	return list(/obj/item/pen/fourcolor)

/obj/item/organ/cyberimp/arm/toolkit/tape_recorder
	name = "universal recorder implant"
	desc = "A tape recorder implanted within the forearm. Triple press button on wrist to quickly start and stop recording. Further controls on inside facing of casette slot panel."

/obj/item/organ/cyberimp/arm/toolkit/tape_recorder/get_init_items()
	return list(/obj/item/taperecorder)

/obj/item/organ/cyberimp/arm/toolkit/foamforce_implant
	name = "donksoft pop-up blaster implant"
	desc = "An implanted foam dart blaster from Donksoft. Do not aim at face. Do not use modified darts."

/obj/item/organ/cyberimp/arm/toolkit/foamforce_implant/get_init_items()
	return list(/obj/item/gun/ballistic/toy/foamforce_implant)

//LEFT ARM IMPLANTS
/obj/item/organ/cyberimp/arm/toolkit/power_cord/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/rope/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/lighter/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/seclite/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/pillow/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/penfour/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/tape_recorder/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/foamforce_implant/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

//RIGHT ARM IMPLANTS
/obj/item/organ/cyberimp/arm/toolkit/power_cord/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/rope/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/lighter/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/seclite/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/pillow/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/penfour/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/tape_recorder/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/foamforce_implant/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

//S.A.Y.A ARMBLADES PORT FROM MONKESTATION 2.0 START

#define COMPANY_MURAMASA "It has <b>[span_blue("Muramasa Munitions")]</b> stamped onto it."

/obj/item/organ/cyberimp/arm/toolkit/armblade/shield
	name = "S.A.Y.A. arm defense system implants"
	desc = "Shield blade implants that allow user to block upcoming attacks at the cost of mobility and offense."
	icon = 'modular_zubbers/icons/obj/implants/SAYA_armblade.dmi'
	icon_state = "shield_mantis"

/obj/item/organ/cyberimp/arm/toolkit/armblade/shield/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG
	valid_zones = list(BODY_ZONE_L_ARM = ORGAN_SLOT_LEFT_ARM_AUG)

/obj/item/organ/cyberimp/arm/toolkit/armblade/shield/right_arm
	valid_zones = list(BODY_ZONE_R_ARM = ORGAN_SLOT_RIGHT_ARM_AUG)

/obj/item/organ/cyberimp/arm/toolkit/armblade/shield/emag_act(mob/user, obj/item/card/emag/emag_card)
	to_chat(user, span_notice("[src] shudders as it rejects your tampering! Nothing has changed."))
	return FALSE

/obj/item/melee/implantarmblade/shield
	name = "S.A.Y.A. arm defense system"
	desc = "Durable retractable blade made from hard materials, featuring a wide shield design. Purposefully sacrificing offensive capabilities and user mobility in favor of enhanced protection. Primarily issued to personnel safeguarding valuable targets. One of the many combat augmentations created by Muramasa Munitions."
	icon = 'modular_zubbers/icons/obj/implants/SAYA_armblade.dmi'
	icon_state = "shield_mantis"
	inhand_icon_state = "shield_mantis"
	lefthand_file = 'modular_zubbers/icons/obj/implants/swords_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/obj/implants/swords_righthand.dmi'
	block_sound = 'sound/items/weapons/block_shield.ogg'
	force = 12
	wound_bonus = 10
	armour_penetration = 15
	attack_speed = 10

/obj/item/melee/implantarmblade/shield/hit_reaction(mob/living/carbon/human/owner, atom/movable/hitby, attack_text = "the attack", final_block_chance = 0, damage = 0, attack_type = MELEE_ATTACK, damage_type = BRUTE)
	if(attack_type == OVERWHELMING_ATTACK)
		return FALSE

	if(attack_type == LEAP_ATTACK) //nowhere near big enough to actually stop someone from just tackling you down reliably, but even esword still have a chance
		final_block_chance -= 30

	if(attack_type == PROJECTILE_ATTACK) //not as big or resistant as a normal shield, you can still block some bullets but you shouldn't rely on it entirely
		final_block_chance -= 20

	final_block_chance = clamp(final_block_chance, 0, 100)

	return ..()

/obj/item/melee/implantarmblade/shield/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/manufacturer_examine, COMPANY_MURAMASA)

/obj/item/organ/cyberimp/arm/toolkit/armblade/shield/get_init_items()
	return list(/obj/item/melee/implantarmblade/shield)

/obj/item/melee/implantarmblade/shield/attack_self(mob/living/user)
	if(!user.has_status_effect(/datum/status_effect/shield_mantis_defense))
		if(!dual_saya_check(user))//Checks for if you have two saya armblades in your hands
			to_chat(user, span_warning("You must dual wield blades to enter the stance."))
			return
		if(!do_after(user, 1.5 SECONDS, user, IGNORE_USER_LOC_CHANGE, extra_checks = CALLBACK(src, PROC_REF(dual_saya_check), user)))
			to_chat(user, span_warning("You were interrupted!"))
			return
		user.apply_status_effect(/datum/status_effect/shield_mantis_defense)
		to_chat(user, span_notice("You enter defensive stance with your mantis blades."))
		return
	user.remove_status_effect(/datum/status_effect/shield_mantis_defense)
	to_chat(user, span_notice("You stop blocking with your blades."))

/obj/item/melee/implantarmblade/shield/proc/dual_saya_check(mob/living/user)
	var/equipped_shields = 0
	for(var/hand_index in 1 to user.get_num_held_items())
		var/obj/item/melee/implantarmblade/shield/saya = user.get_item_for_held_index(hand_index)
		if(istype(saya))
			equipped_shields++
			if(equipped_shields >= 2)
				return TRUE
	return FALSE

/obj/item/melee/implantarmblade/shield/attack(mob/living/target, mob/living/user, list/modifiers, list/attack_modifiers)
	if(user.has_status_effect(/datum/status_effect/shield_mantis_defense))
		user.disarm(target, src)
		return TRUE
	else
		return ..()

/obj/item/melee/implantarmblade/shield/dropped(mob/user, silent = FALSE)
	. = ..()
	if(!isliving(user))
		return
	var/mob/living/living_user = user
	if(!living_user.has_status_effect(/datum/status_effect/shield_mantis_defense))
		return
	living_user.remove_status_effect(/datum/status_effect/shield_mantis_defense)

/datum/status_effect/shield_mantis_defense
	id = "mantis_defensive"
	alert_type = /atom/movable/screen/alert/status_effect/shield_mantis_defense
	tick_interval = STATUS_EFFECT_NO_TICK
	//storing held items for when it was applied
	var/list/active_sayas = list()

/datum/status_effect/shield_mantis_defense/on_apply()
	. = ..()
	for(var/hand_index in 1 to owner.get_num_held_items())
		var/obj/item/melee/implantarmblade/shield/saya = owner.get_item_for_held_index(hand_index)
		if(istype(saya))
			saya.block_chance += 50
			active_sayas += saya
	owner.add_movespeed_modifier(/datum/movespeed_modifier/shield_blades)
	owner.balloon_alert_to_viewers("starts blocking!")
	RegisterSignal(owner, SIGNAL_ADDTRAIT(TRAIT_INCAPACITATED), PROC_REF(defense_check))
	RegisterSignal(owner, COMSIG_MOB_STATCHANGE, PROC_REF(defense_check))
	RegisterSignal(owner, COMSIG_LIVING_STATUS_UNCONSCIOUS, PROC_REF(defense_check))

/datum/status_effect/shield_mantis_defense/on_remove()
	. = ..()
	for(var/obj/item/melee/implantarmblade/shield/saya in active_sayas)
		saya.block_chance = initial(saya.block_chance) //Resets block chance for right and left hand
	owner.remove_movespeed_modifier(/datum/movespeed_modifier/shield_blades)
	owner.balloon_alert_to_viewers("stops blocking!")
	UnregisterSignal(owner, list(SIGNAL_ADDTRAIT(TRAIT_INCAPACITATED), COMSIG_MOB_STATCHANGE, COMSIG_LIVING_STATUS_UNCONSCIOUS))

/datum/status_effect/shield_mantis_defense/proc/defense_check()
	SIGNAL_HANDLER
	if(owner.stat >= HARD_CRIT || owner.IsUnconscious() || HAS_TRAIT_FROM(owner, TRAIT_INCAPACITATED, STAMINA))
		owner.remove_status_effect(/datum/status_effect/shield_mantis_defense)

/atom/movable/screen/alert/status_effect/shield_mantis_defense
	name = "Defensive stance"
	desc = "You are blocking attacks and projectiles with your armblades. During that, you can't attack and will be slowed down."
	icon = 'modular_zubbers/icons/obj/implants/SAYA_armblade.dmi'
	icon_state = "shield_blade"

//blocking with blades slow you down
/datum/movespeed_modifier/shield_blades
	multiplicative_slowdown = 1.25

/obj/item/autosurgeon/saya_armblade
	desc = "An autosurgeon that contains a S.A.Y.A armblade implant."
	starting_organ = /obj/item/organ/cyberimp/arm/toolkit/armblade/shield
	uses = 1

/obj/item/autosurgeon/saya_armblade/r //left and right version to prevent the blueshield accidentally installing both on the same arm and needing surgery
	name = "RIGHT S.A.Y.A. autosurgeon"
	desc = "A single use autosurgeon that contains a S.A.Y.A. armblade augment. A screwdriver can be used to remove it, but implants can't be placed back in. \
		A label to the side explains how the shielding functionalities only work when two identical implants are installed on different arms, and that after a number \
		of complaints, the autosurgeons have been configured to only work with one arm specifically. This one has 'RIGHT' written on big red letters."
	starting_organ = /obj/item/organ/cyberimp/arm/toolkit/armblade/shield/right_arm

/obj/item/autosurgeon/saya_armblade/l
	name = "LEFT S.A.Y.A. autosurgeon"
	desc = "A single use autosurgeon that contains a S.A.Y.A. armblade augment. A screwdriver can be used to remove it, but implants can't be placed back in. \
		A label to the side explains how the shielding functionalities only work when two identical implants are installed on different arms, and that after a number \
		of complaints, the autosurgeons have been configured to only work with one arm specifically. This one has 'LEFT' written on big red letters."
	starting_organ = /obj/item/organ/cyberimp/arm/toolkit/armblade/shield/left_arm

#undef COMPANY_MURAMASA
//S.A.Y.A ARMBLADES PORT FROM MONKESTATION 2.0 END
