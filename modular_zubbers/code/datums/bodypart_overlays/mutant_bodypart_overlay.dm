/// The greatest amount of colors that can be in a matrixed bodypart_overlay.
#define MAX_MATRIXED_COLORS 3
/// Default value for alpha, making it fully opaque.
#define ALPHA_OPAQUE 255
/// Maps matrixed color layer names to their index in draw_color, so overlays can be
/// colored by NAME instead of by creation position (which breaks on color gaps).
#define MATRIXED_COLOR_INDEX_BY_NAME list("primary" = 1, "secondary" = 2, "tertiary" = 3)

/datum/bodypart_overlay/mutant
	/// Alpha value associated to the overlay, to be inherited from the parent limb.
	var/alpha = ALPHA_OPAQUE
	/// An associative list of color indexes (i.e. "1") to boolean that says
	/// whether or not that color should get an emissive overlay. Can be null.
	var/list/emissive_eligibility_by_color_index
	/// A simple list of indexes to color (as we don't want to color emissives, MOD overlays or inner ears)
	var/list/overlay_indexes_to_color
	/// Whether or not this overlay can be affected by MODsuit-related procs.
	var/modsuit_affected = FALSE
	/// A simple cache of what the last icon_states built were.
	/// It's really only there to help with debugging what's happening.
	var/list/last_built_icon_states
	/// Color layer names ("primary"/"secondary"/"tertiary") used to build each matrixed
	/// overlay, in creation order. Lets color_images() pick colors by name instead of by
	/// position, so accessories with per-layer color gaps don't get silently mis-colored.
	var/list/built_color_layer_names

/**
 * Allows us to set the appearance from data that's located within the provided DNA,
 * for a little more control over what exactly is displayed.
 *
 * Arguments:
 * * dna - The `/datum/dna` datum from which we're going to be extracting the data to set the
 * * accessory_name - instead of using the name from mutant_bodyparts[feature_key] you can optionally pass one explicitly
 * * feature_key - same as with accessory_key, you can optionally pass a feature_key explicitly
 * appearance.
 */
/datum/bodypart_overlay/mutant/proc/set_appearance_from_dna(datum/dna/dna, accessory_name, feature_key, obj/item/bodypart/limb)
	if(isnull(feature_key)) // if not explicitly set, just use the feature_key of the bodypart_overlay
		feature_key = src.feature_key
	var/list/mutantparts_list = dna.mutant_bodyparts
	if(isnull(mutantparts_list[feature_key]))
		return FALSE
	var/list/mutant_part = mutantparts_list[feature_key]
	sprite_datum = fetch_sprite_datum_from_name(accessory_name ? accessory_name : mutant_part[MUTANT_INDEX_NAME])
	modsuit_affected = sprite_datum.use_custom_mod_icon
	draw_color = mutantparts_list[feature_key][MUTANT_INDEX_COLOR_LIST]
	build_emissive_eligibility(mutantparts_list[feature_key][MUTANT_INDEX_EMISSIVE_LIST])
	return TRUE

// We do this here like this so that we handle matrixed color bodypart overlays and emissives.
/datum/bodypart_overlay/mutant/get_overlay(obj/item/bodypart/limb, layer_index, layer_real)
	inherit_color(limb) // If draw_color is not set yet, go ahead and do that (matches upstream, needed for ORGAN_COLOR_INHERIT overlays)
	. = get_images(limb, layer_index, layer_real)
	color_images(., limb, layer_index)
	. = add_emissives(., limb)

/datum/bodypart_overlay/mutant/snout/get_overlay(obj/item/bodypart/limb, layer_index, layer_real)
	. = ..()

/datum/bodypart_overlay/mutant/snout/set_appearance_from_dna(datum/dna/dna, accessory_name, feature_key, obj/item/bodypart/limb)
	. = ..()

/// Generate a unique key based on our sprites. So that if we've aleady drawn these sprites,
/// they can be found in the cache and wont have to be drawn again (blessing and curse, but mostly curse)
/datum/bodypart_overlay/mutant/icon_render_key(obj/item/bodypart/limb)
	. = list()
	. += "[get_base_icon_state()]"
	. += "[get_feature_key_for_overlay()]"
	. += "[sprite_datum.get_special_icon(limb?.owner)]"

	// MOD overlays on mutant parts
	if(modsuit_affected && sprite_datum?.mod_overlay_active(limb?.owner))
		. += "MOD_[sprite_datum.get_hardlight_theme_key(limb?.owner)]"

	if(islist(draw_color))
		for(var/sub_color in draw_color)
			. += "[sub_color]"

	else
		. += "[draw_color]"

	if(alpha != ALPHA_OPAQUE)
		. += "[alpha]"

	if(emissive_eligibility_by_color_index)
		for(var/emissive_boolean in emissive_eligibility_by_color_index)
			. += emissive_boolean

	if(modsuit_affected)
		var/obj/item/mod/control/modsuit_control = locate() in limb?.owner?.get_equipped_items()
		if(!isnull(modsuit_control))
			. += "[modsuit_control.get_hardlight_color()]_[modsuit_control.active]"

	return .

/**
 * Helper to fetch the `feature_key` of the bodypart_overlay, so that it can be
 * overriden in the cases where `feature_key` is not what we want to use here.
 */
/datum/bodypart_overlay/mutant/proc/get_feature_key_for_overlay()
	return sprite_datum?.feature_key_override || feature_key

/datum/bodypart_overlay/mutant/can_draw_on_bodypart(obj/item/bodypart/bodypart_owner, mob/living/carbon/owner)
	if(!..())
		return FALSE
	var/mob/living/carbon/human/human = owner || bodypart_owner.owner
	if(!istype(human))
		return TRUE
	return !isnull(sprite_datum) && !sprite_datum.is_hidden(human)

/// Get the images we need to draw on the person. Called from get_overlay() which is called from _bodyparts.dm.
/// `limb` can be null.
/// This is different from the base procs as it allows for multiple overlays to
/// be generated for one bodypart_overlay. Useful for matrixed color mutant bodyparts.
/datum/bodypart_overlay/mutant/proc/get_images(obj/item/bodypart/limb, layer_index, layer_real)
	if(!sprite_datum)
		CRASH("Trying to call get_images() on [type] while it didn't have a sprite_datum. This shouldn't happen, report it as soon as possible.")

	var/returned_images = list()
	var/gender = (limb?.limb_gender == FEMALE) ? "f" : "m"

	overlay_indexes_to_color = list()
	built_color_layer_names = list()
	var/index = 1

	var/mob/living/carbon/human/owner = limb?.owner

	last_built_icon_states = list()

	var/mutable_appearance/mod_overlay
	if(sprite_datum.mod_overlay_active(owner))
		mod_overlay = mutable_appearance(layer = layer_real)
		if(sprite_datum.center)
			center_image(mod_overlay, sprite_datum.special_x_dimension ? sprite_datum.get_special_x_dimension(owner) : sprite_datum.dimension_x, sprite_datum.dimension_y)

	switch(sprite_datum.color_src)
		if(USE_MATRIXED_COLORS)
			for (var/color_index in sprite_datum.color_layer_names)

				var/mutable_appearance/color_layer_image = get_singular_image(build_icon_state_bubber(gender, layer_index, sprite_datum.color_layer_names[color_index]), layer_index, layer_real, owner, limb = limb)
				returned_images += color_layer_image

				overlay_indexes_to_color += index
				built_color_layer_names += sprite_datum.color_layer_names[color_index]
				index++

				if(mod_overlay)
					var/icon/mod_icon = sprite_datum.get_custom_mod_icon(owner, color_layer_image)
					if(mod_icon)
						mod_overlay.add_overlay(mutable_appearance(mod_icon))

		else
			var/mutable_appearance/image_to_return = get_singular_image(build_icon_state_bubber(gender, layer_index), layer_index, layer_real, owner, limb = limb)
			returned_images = list(image_to_return)
			overlay_indexes_to_color += index

			if(mod_overlay)
				var/icon/mod_icon = sprite_datum.get_custom_mod_icon(owner, image_to_return)
				if(mod_icon)
					mod_overlay.add_overlay(mutable_appearance(mod_icon))

	if(sprite_datum.has_inner)
		returned_images += get_singular_image(build_icon_state_bubber(gender, layer_index, feature_key_suffix = "inner"), layer_index, layer_real, owner, limb = limb)

	// Gets the icon_state of a single or matrix colored accessory and overlays it with a texture
	if(mod_overlay)
		returned_images += mod_overlay

	return returned_images

// Cybernetic cat ears - special case - need a unique version for each inner color.
/datum/bodypart_overlay/mutant/cat_ears/cybernetic/icon_render_key(obj/item/bodypart/limb)
	. = ..()
	. += inner_color

/// Colors the given overlays list. Limb can be null.
/// This is different from the base procs as it allows for multiple overlays to be colored at once.
/// Useful for matrixed color mutant bodyparts.

/// Colors the given overlays list. Limb can be null.
/// This is different from the base procs as it allows for multiple overlays to be colored at once.
/// Useful for matrixed color mutant bodyparts.
/datum/bodypart_overlay/mutant/proc/color_images(list/image/overlays, obj/item/bodypart/limb, layer_index)
	if(!sprite_datum || !overlays)
		return

	if(limb?.is_husked)
		if(sprite_datum.color_src == USE_MATRIXED_COLORS) //Matrixed+husk needs special care, otherwise we get sparkle dogs
			draw_color = HUSK_COLOR_LIST
		else
			draw_color = "#AAA" //The gray husk color

	var/i = 1 // Starts at 1 for color layers.
	alpha = limb?.alpha || ALPHA_OPAQUE

	for(var/index_to_color in overlay_indexes_to_color)
		if(index_to_color > length(overlays))
			break

		var/image/overlay = overlays[index_to_color]

		switch(sprite_datum.color_src)
			if(USE_ONE_COLOR)
				overlay.color = islist(draw_color) ? draw_color[i] : draw_color

			if(USE_MATRIXED_COLORS)
				// Pick the color by the layer's NAME rather than positionally, so a sprite
				// whose DMI has color gaps (e.g. primary+tertiary but no secondary) still
				// gets the right colors instead of everything shifting down a slot.
				var/color_name = built_color_layer_names[i]
				var/color_slot = MATRIXED_COLOR_INDEX_BY_NAME[color_name] || i

				if (color_slot > length(draw_color))
					overlay.color = islist(draw_color) ? draw_color[length(draw_color)] : draw_color
				else
					overlay.color = islist(draw_color) ? draw_color[color_slot] : draw_color
				i++

			else
				overlay.color = limb?.color

		overlay.alpha = alpha

/**
 * Helper to generate the icon_state for the bodypart_overlay we're trying to draw.
 *
 * Arguments:
 * * gender - The gender of the limb. Can be "f" or "m".
 * * layer_index - The icon state postfix of the layer being drawn (e.g. EXTERNAL_FRONT = "FRONT").
 * * color_layer - The color_layer of this icon_state, if any. Should be either "primary", "secondary", "tertiary" or `null`.
 * Defaults to `null`.
 * * feature_key_suffix - A string that will be directly appended to the result
 * of `get_feature_key_for_overlay()`. Defaults to `null`.
 */
/datum/bodypart_overlay/mutant/proc/build_icon_state_bubber(gender, layer_index, color_layer = null, feature_key_suffix = null)
	var/list/icon_state_builder = list()

	icon_state_builder += sprite_datum.gender_specific ? gender : "m" //Male is default because sprite accessories are so ancient they predate the concept of not hardcoding gender
	icon_state_builder += get_feature_key_for_overlay() + feature_key_suffix
	icon_state_builder += get_base_icon_state()
	icon_state_builder += layer_index

	if(color_layer)
		icon_state_builder += color_layer

	var/built_icon_state = icon_state_builder.Join("_")

	LAZYADD(last_built_icon_states, built_icon_state)

	return built_icon_state

/**
 * Helper to generate one individual image for a multi-image overlay.
 * Very similar to get_image(), just a little simplified.
 *
 * Arguments:
 * * image_icon_state - The icon_state of the mutable_appearance we want to get.
 * * layer_index - The icon state postfix of the layer being drawn.
 * * layer_real - The actual (negative, float) layer the appearance will be drawn on.
 * * owner - The owner of the limb this is drawn on. Can be null.
 * * icon_override - The icon to use for the mutable_appearance, rather than
 * `sprite_datum.icon`. Default is `null`, and its value will be used if it's
 * anything else.
 */
/datum/bodypart_overlay/mutant/proc/get_singular_image(image_icon_state, layer_index, layer_real, mob/living/carbon/human/owner, icon_override = null, obj/item/bodypart/limb)
	// We get from icon_override if it is filled, and from sprite_datum.icon if not.
	var/mutable_appearance/appearance = mutable_appearance(icon_override || sprite_datum.get_special_icon(owner), image_icon_state, layer = layer_real)

	if(sprite_datum.center)
		center_image(appearance, sprite_datum.special_x_dimension ? sprite_datum.get_special_x_dimension(owner) : sprite_datum.dimension_x, sprite_datum.dimension_y)

	return appearance

/* // TO-DO: Fix this mess.
// Special case - fish tail
/datum/bodypart_overlay/mutant/tail/fish/get_singular_image(image_icon_state, image_layer, mob/living/carbon/human/owner, icon_override = null, obj/item/bodypart/limb)
	var/mutable_appearance/appearance = ..()
	// We add all appearances the parent bodypart has to the tail to inherit scales and fancy effects
	// but most other organs don't want to inherit those so we do it here and not on parent
	for (var/datum/bodypart_overlay/texture/texture in limb.bodypart_overlays)
		if(texture.can_draw_on_bodypart(limb, limb.owner, limb.is_husked))
			texture.modify_bodypart_appearance(appearance)
	return appearance
*/

/**
 * Helper proc to add the appropriate emissives to the overlays, based on the preferences.
 *
 * Arguments:
 * * overlays - The list of mutable appearances previously generated and colored.
 * * limb - The limb containing this bodypart_overlay. Cannot be null, otherwise
 * there's going to be issues with how the emissives are generated, so it won't
 * add them if the limb is missing, somehow.
 */
/datum/bodypart_overlay/mutant/proc/add_emissives(list/mutable_appearance/overlays, obj/item/bodypart/limb)
	if(!limb || !length(emissive_eligibility_by_color_index))
		return overlays

	var/list/mutable_appearance/emissives
	var/max = min(MAX_MATRIXED_COLORS, length(overlays)) // only care about the first 3 indexes
	for(var/index = 1 to max)
		if(emissive_eligibility_by_color_index[index])
			var/mutable_appearance/overlay = overlays[index]
			var/mutable_appearance/new_emissive = emissive_appearance(overlay.icon, overlay.icon_state, offset_spokesman = limb, layer = overlay.layer)
			// emissive_appearance() builds a fresh appearance from scratch, so it doesn't inherit the pixel_w/pixel_z offset center_image() applies to wide sprites (taur, wings, etc.) - without
			new_emissive.pixel_w = overlay.pixel_w
			new_emissive.pixel_z = overlay.pixel_z
			LAZYADD(emissives, new_emissive)

	return emissives ? (overlays + emissives) : overlays

/**
 * Builds `emissive_eligibility_by_layer` from the input list of three booleans.
 * Will not do anything if the given argument is `null`.
 */
/datum/bodypart_overlay/mutant/proc/build_emissive_eligibility(list/emissive_eligibility)
	if(!emissive_eligibility || !islist(emissive_eligibility))
		return

	emissive_eligibility_by_color_index = list()

	for(var/eligibility in emissive_eligibility)
		emissive_eligibility_by_color_index += eligibility

#undef MAX_MATRIXED_COLORS
#undef ALPHA_OPAQUE
#undef MATRIXED_COLOR_INDEX_BY_NAME
