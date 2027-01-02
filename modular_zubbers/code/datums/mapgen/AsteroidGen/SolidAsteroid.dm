///Creates a solid asteroid in a roughly eliptical shape
/datum/map_generator/solid_asteroid
	var/name = "Solid asteroid generator"
	/// Closed turf types that make up the asteroid. Weighted list
	var/list/closed_turf_types = list(/turf/closed/mineral/random = 1)
	/// Open turf types that make up the asteroid. Weighted list
	var/list/open_turf_types = list(/turf/open/misc/asteroid/airless = 1)
	/// Rare mobs to appear inside the asteroid. Not weighted. LAZYLIST
	var/list/rare_mobs
	/// Rare objects to appear inside the asteroid. Not weighted. LAZYLIST
	var/list/rare_loot

	/// Size of the x semiaxis
	var/semiaxis_a = 5
	/// Size of the y semiaxis
	var/semiaxis_b = 5
	/// Centre X of the generator
	var/centre_x = 128
	/// Centre Y of the generator
	var/centre_y = 128
	/// Edge variance, this is a % chance for corner tiles to be missing,
	/// to make the rocks look more rocky.
	var/edge_variance = null

/datum/map_generator/solid_asteroid/New()
	. = ..()
	closed_turf_types = expand_weights(closed_turf_types)
	open_turf_types = expand_weights(open_turf_types)

/datum/map_generator/solid_asteroid/generate_terrain(list/turfs, area/generate_in)
	. = ..()
	var/start_time = REALTIMEOFDAY

	for(var/turf/gen_turf as anything in turfs) // Time to generate
		var/turf_type = generate_turf_type(gen_turf)
		gen_turf.ChangeTurf(turf_type)

/// Actually checks if a turf is solid.
/// Good ol' elipse
/// Returns null for ignoring the tile, otherwise returns the type of turf to generate
/datum/map_generator/solid_asteroid/proc/generate_turf_type(turf/to_check)
	var/x_variance = to_check.x - centre_x // x - x_0 part of the function
	var/sqrt_content = semiaxis_b * semiaxis_b - ((semiaxis_b * semiaxis_b * x_variance * x_variance)/(semiaxis_a * semiaxis_a)) // Everything inside the square root
	if(sqrt_content < 0)
		return null // Oops we're outside of the definition of the function!

	var/final_sqrt = sqrt(sqrt_content)
	// Highest y allowed
	var/upper_y = final_sqrt + centre_y
	// Lowest y allowed
	var/lower_y = centre_y - final_sqrt

	return (to_check.y < upper_y && to_check.y > lower_y) ? pick(closed_turf_types) : null
