/obj/item
	/// If TRUE, then moving will not cancel resisting out of the item.
	var/breakout_while_moving = FALSE

/obj/item/restraints/handcuffs/silver
	name = "silver handcuffs"
	desc = "A pair of silver handcuffs. Their brittle construction allows them to be used only once, and normal crew have little trouble breaking out of them, even while being moved, and they will shatter if the wearer takes a beating. \
	But some say they can contain certain creatures of the night..."
	breakouttime = 30 SECONDS
	w_class = WEIGHT_CLASS_NORMAL

	color = list(
		1, 0, 0,
		0, 1, 0,
		0, 0, 1,
		0.4,0.4,0.4
	)

/obj/item/restraints/handcuffs/silver/apply_cuffs(mob/living/carbon/target, mob/user, dispense = FALSE)
	if(target.handcuffed)
		return
	if(!dispense && !user.temporarilyRemoveItemFromInventory(src))
		return

	target.equip_to_slot(new /obj/item/restraints/handcuffs/silver/used(target), ITEM_SLOT_HANDCUFFED)
	SEND_SIGNAL(target, COMSIG_MOB_HANDCUFFED)

	if (target.handcuffed && HAS_MIND_TRAIT(target, TRAIT_VAMPIRE_ALIGNED))
		target.apply_status_effect(/datum/status_effect/silver_cuffed)

	if(!dispense)
		qdel(src)

/obj/item/restraints/handcuffs/silver/used
	item_flags = DROPDEL
	/// How much more brute and burn the wearer can take before the cuffs shatter
	var/damage_until_shatter = 30

/obj/item/restraints/handcuffs/silver/used/equipped(mob/living/user, slot)
	. = ..()
	if(slot & ITEM_SLOT_HANDCUFFED)
		RegisterSignal(user, COMSIG_MOB_AFTER_APPLY_DAMAGE, PROC_REF(on_wearer_damaged))
	if(!HAS_MIND_TRAIT(user, TRAIT_VAMPIRE_ALIGNED))
		breakout_while_moving = TRUE

/obj/item/restraints/handcuffs/silver/used/dropped(mob/user)
	UnregisterSignal(user, COMSIG_MOB_AFTER_APPLY_DAMAGE)
	user.visible_message(span_danger("\The [src] shatter into a hundred pieces!"))

	return ..()

/obj/item/restraints/handcuffs/silver/used/proc/on_wearer_damaged(mob/living/carbon/source, damage_dealt, damagetype)
	SIGNAL_HANDLER

	if(damagetype != BRUTE && damagetype != BURN)
		return
	var/warn_threshold = initial(damage_until_shatter) / 3
	var/previous_damage_left = damage_until_shatter
	damage_until_shatter -= damage_dealt
	if(damage_until_shatter <= 0)
		source.dropItemToGround(src, force = TRUE)
		source.balloon_alert_to_viewers("cuffs shatter from damage!")
		// ensure they escape from grip
		source.pulledby?.stop_pulling()
		source.changeNext_move(0)
		playsound(source, SFX_SHATTER, vol = 50, vary = TRUE)
		return
	if(previous_damage_left > warn_threshold && damage_until_shatter <= warn_threshold)
		source.visible_message(span_warning("\The [src] around [source]'s wrists start to crack!"))
		source.balloon_alert_to_viewers("cuffs crack from damage!")
		playsound(source, 'sound/effects/wounds/crack2.ogg', vol = 40, vary = TRUE)

/datum/status_effect/silver_cuffed
	id = "silver cuffed"
	alert_type = null
	processing_speed = STATUS_EFFECT_NORMAL_PROCESS
	remove_on_fullheal = TRUE

/datum/status_effect/silver_cuffed/on_apply()
	if(!iscarbon(owner))
		return FALSE
	return TRUE

/datum/status_effect/silver_cuffed/tick(seconds_between_ticks)
	var/mob/living/carbon/carbon_owner = owner
	if(!istype(carbon_owner.handcuffed, /obj/item/restraints/handcuffs/silver))
		qdel(src)

/datum/crafting_recipe/silver_cuffs
	name = "Silver Cuffs"
	result = /obj/item/restraints/handcuffs/silver
	reqs = list(
		/obj/item/restraints/handcuffs = 1,
		/obj/item/stack/sheet/mineral/silver = 1,
	)
	time = 3 SECONDS
	category = CAT_MISC
