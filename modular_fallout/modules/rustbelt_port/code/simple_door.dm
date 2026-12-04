/**
 * Simple doors: wooden, metal, store and tent doors that open by hand.
 * A small rewrite of the Rustbelt-Reclaimers version (AGPLv3), without padlocks or deadbolts.
 *
 * Sprites in the door's icon file use door_type as their prefix:
 * "[door_type]" closed, "[door_type]open" open, "[door_type]opening" / "[door_type]closing" animations.
 * Subtypes (generated/structures.dm) only set icon, door_type, name and desc.
 */
/obj/structure/simple_door
	name = "wooden door"
	desc = "It opens and closes - nothing out of the ordinary."
	icon = 'modular_fallout/modules/rustbelt_port/icons/icons/fallout/structures/doors.dmi'
	icon_state = "house"
	opacity = TRUE
	density = TRUE
	anchored = TRUE
	layer = CLOSED_DOOR_LAYER
	max_integrity = 300
	/// Sprite prefix, see above.
	var/door_type = "house"
	/// Whether the door blocks sight when closed. Glass and barred doors set this to FALSE.
	var/base_opacity = TRUE
	var/open_sound = 'sound/machines/door/door_open.ogg'
	var/close_sound = 'sound/machines/door/door_close.ogg'
	/// Whether we are currently open.
	var/is_open = FALSE
	/// Whether an open/close animation is playing.
	var/moving = FALSE

/obj/structure/simple_door/Initialize(mapload)
	. = ..()
	icon_state = door_type
	set_opacity(base_opacity)
	// Like the source codebase: half the doors in a ruined town start out open.
	if(mapload && prob(50))
		set_open(TRUE, animate = FALSE)

/obj/structure/simple_door/attack_hand(mob/user, list/modifiers)
	. = ..()
	if(.)
		return
	toggle(user)

/obj/structure/simple_door/attack_paw(mob/user, list/modifiers)
	return attack_hand(user, modifiers)

/obj/structure/simple_door/Bumped(atom/movable/bumper)
	. = ..()
	if(!is_open && isliving(bumper))
		var/mob/living/bumping_mob = bumper
		if(bumping_mob.mob_size > MOB_SIZE_TINY && !HAS_TRAIT(bumping_mob, TRAIT_HANDS_BLOCKED))
			toggle(bumping_mob)

/obj/structure/simple_door/proc/toggle(mob/user)
	if(moving)
		return
	if(is_open && locate(/mob/living) in loc)
		return // someone is standing in the doorway
	set_open(!is_open, animate = TRUE)

/obj/structure/simple_door/proc/set_open(new_state, animate)
	if(animate)
		moving = TRUE
		playsound(src, new_state ? open_sound : close_sound, 30, FALSE)
		flick("[door_type][new_state ? "opening" : "closing"]", src)
		addtimer(CALLBACK(src, PROC_REF(finish_move)), 0.4 SECONDS)
	is_open = new_state
	icon_state = new_state ? "[door_type]open" : door_type
	set_density(!new_state)
	set_opacity(new_state ? FALSE : base_opacity)
	layer = new_state ? OPEN_DOOR_LAYER : CLOSED_DOOR_LAYER

/obj/structure/simple_door/proc/finish_move()
	moving = FALSE

/obj/structure/simple_door/CanAllowThrough(atom/movable/mover, border_dir)
	. = ..()
	if(is_open)
		return TRUE
