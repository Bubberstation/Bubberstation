/// How far the sweep reaches from the holder.
#define CHONKY_TAIL_SWEEP_RANGE 1
/// Stamina damage dealt to thee tails owner per sweeped.
#define CHONKY_TAIL_STAMINA_COST 4
/// Deciseconds between sweeps.
#define CHONKY_TAIL_COOLDOWN 10
/// How many targets a single sweep can catch.
#define CHONKY_TAIL_MAX_TARGETS 3
// Eventually, we should actually check for a tail lol.
/datum/element/chonky_tail
	/// Tracks when each holder last swept, keyed by mob reference.
	var/list/last_sweep_times // amazing list of incredible cooldowns aaaaaa

/datum/element/chonky_tail/Attach(datum/target)
	. = ..()
	if(!ismob(target))
		return ELEMENT_INCOMPATIBLE
	if(!HAS_TRAIT(target, TRAIT_CHONKY_TAIL))
		stack_trace("[type] added to [target] without adding TRAIT_CHONKY_TAIL first. Please use AddElementTrait instead.")
	RegisterSignal(target, COMSIG_MOVABLE_MOVED, PROC_REF(on_moved))
	RegisterSignal(target, COMSIG_ATOM_DIR_CHANGE, PROC_REF(on_dir_change))
	if(!last_sweep_times)
		last_sweep_times = list()

/datum/element/chonky_tail/Detach(datum/source)
	. = ..()
	UnregisterSignal(source, list(COMSIG_MOVABLE_MOVED, COMSIG_ATOM_DIR_CHANGE))
	if(last_sweep_times)
		last_sweep_times -= source

/datum/element/chonky_tail/proc/on_moved(atom/movable/mover, atom/old_loc, direction, forced)
	SIGNAL_HANDLER
	if(forced || CHECK_MOVE_LOOP_FLAGS(mover, MOVEMENT_LOOP_OUTSIDE_CONTROL))
		return
	if(!direction)
		return
	sweep(mover, turn(direction, 180))

/datum/element/chonky_tail/proc/on_dir_change(atom/movable/mover, old_dir, new_dir)
	SIGNAL_HANDLER
	if(!new_dir || new_dir == old_dir)
		return
	if(mover.last_move)
		return
	sweep(mover, turn(new_dir, 180))

/datum/element/chonky_tail/proc/sweep(mob/holder, sweep_dir)
	if(last_sweep_times[holder] && (world.time - last_sweep_times[holder] < CHONKY_TAIL_COOLDOWN))
		return
	last_sweep_times[holder] = world.time

	var/turf/center = get_turf(holder)
	if(!center)
		return

	var/swept_count = 0
	for(var/dir in GLOB.cardinals)
		if(swept_count >= CHONKY_TAIL_MAX_TARGETS)
			return
		var/turf/neighbor = get_step(center, dir)
		if(!neighbor)
			continue
		for(var/atom/movable/candidate in neighbor)
			if(swept_count >= CHONKY_TAIL_MAX_TARGETS)
				return
			if(candidate == holder || candidate.anchored || candidate.density)
				continue
			if(candidate.throwing || istype(candidate, /mob/living) && (candidate:buckled || candidate:incapacitated))
				continue
			if(!isturf(candidate.loc))
				continue
			sweep_atom(holder, candidate, sweep_dir)
			swept_count++

/datum/element/chonky_tail/proc/sweep_atom(mob/holder, atom/movable/target, sweep_dir)
	var/turf/destination = get_step(get_turf(target), sweep_dir)
	if(!destination)
		return

/* 	holder.visible_message(span_warning("[holder]'s tail sweeps [target] aside!"), \
		span_notice("You sweep [target] aside with your tail!"), \
		ignored_mobs = list(holder, target)) */

	if(ismob(target))
		var/mob/living/living_target = target
		holder.apply_damage(CHONKY_TAIL_STAMINA_COST, STAMINA) // smacking your tail around is painful
		// Shove them one tile in the sweep direction.
		var/turf/theirs = get_step(get_turf(living_target), sweep_dir)
		if(theirs)
			living_target.forceMove(theirs)
		return

	target.throw_at(destination, range = 1, speed = 1, thrower = holder, spin = FALSE)
