/// Every vassal and thrall gets one arrow on their own HUD pointing back at us.
/datum/antagonist/vampire/proc/refresh_follower_arrows()
	for(var/datum/antagonist/follower as anything in vassals + thralls)
		point_arrow(follower, follower.owner.current)

/datum/antagonist/vampire/proc/point_arrow(datum/antagonist/follower, mob/living/follower_body)
	var/atom/movable/screen/arrow/vampire_master/arrow = follower_arrows[follower]
	var/datum/hud/follower_hud = follower_body?.hud_used
	if(arrow && (QDELETED(arrow) || arrow.hud != follower_hud))
		clear_arrow(follower, follower_body)
		arrow = null
	var/turf/target = get_turf(owner?.current)
	var/turf/origin = get_turf(follower_body)
	if(!follower_hud || !target || !origin)
		return
	if(!arrow)
		arrow = follower_hud.add_screen_object(/atom/movable/screen/arrow/vampire_master, null, HUD_GROUP_INFO, update_screen = TRUE)
		follower_arrows[follower] = arrow
	arrow.aim_at(target, origin)

/datum/antagonist/vampire/proc/clear_arrow(datum/antagonist/follower, mob/living/follower_body)
	var/atom/movable/screen/arrow/vampire_master/arrow = follower_arrows[follower]
	follower_arrows -= follower
	if(QDELETED(arrow))
		return
	var/datum/hud/follower_hud = arrow.hud
	if(follower_hud)
		follower_hud.remove_screen_object(arrow)
	else
		qdel(arrow)
