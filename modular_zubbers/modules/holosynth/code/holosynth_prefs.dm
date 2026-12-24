// Character-scoped holosynth prefs. apply_to_human seeds dna.features and asks the species to re-apply the filter.

/// Holosynth color preference
/datum/preference/color/mutant/holosynth_color
	category = PREFERENCE_CATEGORY_SECONDARY_FEATURES
	savefile_identifier = PREFERENCE_CHARACTER
	savefile_key = "holo_color"
	relevant_inherent_trait = TRAIT_HOLOSYNTH

/datum/preference/color/mutant/holosynth_color/create_default_value()
	return COLOR_WHITE

/datum/preference/color/mutant/holosynth_color/apply_to_human(mob/living/carbon/human/target, value, datum/preferences/preferences)
	if(value != COLOR_WHITE)
		// Nudge near-black choices up to the darkest legible hologram instead of snapping to white,
		// preserving the picked hue. Pure black has no hue to preserve → settle on dark gray.
		var/list/rgb_list = rgb2num(value)
		var/brightest = max(rgb_list[1], rgb_list[2], rgb_list[3])
		if(brightest < 80)
			if(brightest == 0)
				value = rgb(80, 80, 80)
			else
				var/scale = 80 / brightest
				value = rgb(rgb_list[1] * scale, rgb_list[2] * scale, rgb_list[3] * scale)
	target.dna.features["holo_color"] = value
	var/datum/species/synthetic/holosynth/species = target.dna?.species
	if(istype(species))
		species.refresh_opacity(target)

/// How solid the holosynth looks (integer percentage). 60 is the floor — any lower invites camouflage; 100 is solid.
/datum/preference/numeric/holosynth_transparency
	category = PREFERENCE_CATEGORY_SECONDARY_FEATURES
	savefile_identifier = PREFERENCE_CHARACTER
	savefile_key = "holo_transparency"
	relevant_inherent_trait = TRAIT_HOLOSYNTH
	minimum = 60
	maximum = 100

/datum/preference/numeric/holosynth_transparency/create_default_value()
	return 60

/datum/preference/numeric/holosynth_transparency/apply_to_human(mob/living/carbon/human/target, value, datum/preferences/preferences)
	target.dna.features["holo_transparency"] = value
	var/datum/species/synthetic/holosynth/species = target.dna?.species
	if(istype(species))
		species.refresh_opacity(target)

/// Whether the scanline flicker filter is rendered on the holosynth.
/datum/preference/toggle/holosynth_scanline
	category = PREFERENCE_CATEGORY_SECONDARY_FEATURES
	savefile_identifier = PREFERENCE_CHARACTER
	savefile_key = "holo_scanline"
	relevant_inherent_trait = TRAIT_HOLOSYNTH
	default_value = TRUE

/datum/preference/toggle/holosynth_scanline/apply_to_human(mob/living/carbon/human/target, value, datum/preferences/preferences)
	target.dna.features["holo_scanline"] = value
	var/datum/species/synthetic/holosynth/species = target.dna?.species
	if(istype(species))
		species.refresh_scanline(target)
