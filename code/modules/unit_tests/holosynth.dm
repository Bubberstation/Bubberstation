/// Basic smoke test for the holosynth species and its projector pen.
/datum/unit_test/holosynth/Run()
	var/mob/living/carbon/human/consistent/holo = allocate(__IMPLIED_TYPE__)
	holo.set_species(/datum/species/synthetic/holosynth)

	TEST_ASSERT(isholosynth(holo), "set_species() did not produce a holosynth")
	TEST_ASSERT(HAS_TRAIT(holo, TRAIT_HOLOSYNTH), "Holosynth is missing TRAIT_HOLOSYNTH")
	TEST_ASSERT(HAS_TRAIT(holo, TRAIT_SYNTHETIC), "Holosynth is missing TRAIT_SYNTHETIC")
	TEST_ASSERT(holo.mob_biotypes & MOB_ROBOTIC, "Holosynth is not marked as a robotic biotype")
	TEST_ASSERT(HAS_TRAIT(holo, TRAIT_RESISTHEAT), "Holosynth is missing heat immunity")
	TEST_ASSERT(HAS_TRAIT(holo, TRAIT_RESISTCOLD), "Holosynth is missing cold immunity")
	TEST_ASSERT(HAS_TRAIT(holo, TRAIT_NOBREATH), "Holosynth is missing breath immunity")

	var/datum/species/synthetic/holosynth/species = holo.dna.species
	TEST_ASSERT(istype(species), "Species datum is not a holosynth")
	TEST_ASSERT(length(species.get_default_mutant_bodyparts()), "Holosynth has no default mutant bodyparts")
	var/list/species_perks = species.get_species_perks()
	var/list/negative_perk_names = list()
	for(var/list/perk as anything in species_perks[SPECIES_NEGATIVE_PERK])
		negative_perk_names += perk[SPECIES_PERK_NAME]
	TEST_ASSERT(!("Heat Vulnerability" in negative_perk_names), "Holosynth should not advertise Heat Vulnerability")
	TEST_ASSERT(!("Cold Vulnerability" in negative_perk_names), "Holosynth should not advertise Cold Vulnerability")
	TEST_ASSERT("Brutal Weakness" in negative_perk_names, "Holosynth should advertise its 3x brute damage weakness")
	TEST_ASSERT("Burn Weakness" in negative_perk_names, "Holosynth should advertise its 5x burn damage weakness")

	holo.remove_filter("HOLO: Color and Transparent")
	var/datum/preference/color/mutant/holosynth_color/color_pref = GLOB.preference_entries[/datum/preference/color/mutant/holosynth_color]
	color_pref.apply_to_human(holo, COLOR_WHITE)
	TEST_ASSERT_NOTNULL(holo.get_filter("HOLO: Color and Transparent"), "Setting holo_color to the default white did not refresh the opacity filter")

	var/list/features = species.get_features()
	TEST_ASSERT("holo_color" in features, "Holosynth color preference is not exposed")
	TEST_ASSERT("holo_transparency" in features, "Holosynth transparency preference is not exposed")
	TEST_ASSERT("holo_scanline" in features, "Holosynth scanline preference is not exposed")

	var/obj/item/holosynth_pen/pen = locate(/obj/item/holosynth_pen) in holo.contents
	TEST_ASSERT_NOTNULL(pen, "Holosynth did not receive its projector pen")
	TEST_ASSERT_NOTNULL(pen.GetComponent(/datum/component/aura_healing/holosynth), "Projector pen has no healing aura")
	TEST_ASSERT_NOTNULL(pen.GetComponent(/datum/component/holoray_trail), "Projector pen has no holoray trail")
	TEST_ASSERT_NOTNULL(holo.GetComponent(/datum/component/glass_passer/holosynth), "Holosynth has no glass passer")
	TEST_ASSERT_NOTNULL(holo.GetComponent(/datum/component/holographic_nature), "Holosynth has no holographic nature")
	TEST_ASSERT_NOTNULL(holo.GetComponent(/datum/component/leash), "Projector pen did not leash its holosynth")

	var/turf/holo_turf = get_turf(holo)
	holo.dropItemToGround(pen, force = TRUE)
	holo.forceMove(pen)
	TEST_ASSERT_EQUAL(holo.loc, pen, "Holosynth could not be stored in their projector pen")
	TEST_ASSERT(holo.can_speak(), "Holosynth cannot speak while stored in the projector pen")
	holo.forceMove(holo_turf)

	// A far-away saved target must not let a recalled holosynth escape its pen's range.
	var/turf/pen_turf = get_turf(pen)
	var/turf/far_turf = locate(1, 1, run_loc_floor_bottom_left.z)
	TEST_ASSERT_NOTNULL(far_turf, "Test map has no turf at the far corner")
	TEST_ASSERT(get_dist(pen_turf, far_turf) > 9, "The far test turf is inside holosynth leash range")
	pen.saved_loc_ref = WEAKREF(far_turf)
	holo.forceMove(pen)
	pen.on_transform(pen, holo, FALSE)
	TEST_ASSERT_EQUAL(get_turf(holo), pen_turf, "Out-of-range deployment should have been refused")
	TEST_ASSERT_EQUAL(pen.saved_loc_ref?.resolve(), pen_turf, "Refused deployment should reset the saved turf to the pen's")
	holo.forceMove(holo_turf)
	pen.saved_loc_ref = WEAKREF(holo_turf)

	// Shuttle rotation must not rotate the holoray's centered sprite offset out of place.
	var/obj/effect/overlay/holoray/holosynth/test_ray = allocate(__IMPLIED_TYPE__)
	test_ray.shuttleRotate(90, ALL)
	TEST_ASSERT_EQUAL(test_ray.pixel_x, -32, "Shuttle rotation shifted the holoray's pixel_x")
	TEST_ASSERT_EQUAL(test_ray.pixel_y, -32, "Shuttle rotation shifted the holoray's pixel_y")
	qdel(test_ray)

	var/obj/item/bodypart/chest/synth/holosynth/chest = holo.get_bodypart(BODY_ZONE_CHEST)
	TEST_ASSERT(istype(chest), "Holosynth is missing its dedicated chest bodypart")
	var/mutable_appearance/glow = chest.glow
	TEST_ASSERT_NOTNULL(glow, "Holosynth chest is missing its emissive glow")
	TEST_ASSERT(islist(holo.update_overlays_on_z) && (glow in holo.update_overlays_on_z), "Holosynth glow is not tracked for z-level updates")

	species.refresh_scanline(holo)
	TEST_ASSERT_NOTNULL(holo.get_filter(HOLOSYNTH_SCANLINE_FILTER_ID), "Enabling the scanline did not add its alpha mask filter")
	TEST_ASSERT(islist(holo.vis_contents) && (GLOB.holo_scanline in holo.vis_contents), "Enabling the scanline did not provide its render source")
	TEST_ASSERT_EQUAL(chest.scanline, GLOB.holo_scanline, "Holosynth chest did not retain the scanline render source")

	holo.set_species(/datum/species/synthetic)

	TEST_ASSERT(!HAS_TRAIT(holo, TRAIT_HOLOSYNTH), "TRAIT_HOLOSYNTH persisted after leaving the species")
	TEST_ASSERT_NULL(holo.GetComponent(/datum/component/glass_passer/holosynth), "Glass passer persisted after leaving the species")
	TEST_ASSERT_NULL(holo.GetComponent(/datum/component/holographic_nature), "Holographic nature persisted after leaving the species")
	TEST_ASSERT_NULL(holo.GetComponent(/datum/component/leash), "Leash persisted after leaving the species")
	TEST_ASSERT_NULL(holo.get_filter("HOLO: Color and Transparent"), "Color/opacity filter persisted after leaving the species")
	TEST_ASSERT_NULL(holo.get_filter(HOLOSYNTH_SCANLINE_FILTER_ID), "Scanline filter persisted after leaving the species")
	TEST_ASSERT(!islist(holo.vis_contents) || !(GLOB.holo_scanline in holo.vis_contents), "Scanline render source persisted after leaving the species")
	TEST_ASSERT(!islist(holo.update_overlays_on_z) || !(glow in holo.update_overlays_on_z), "Emissive glow was left tracked for z-level updates after leaving the species")
	TEST_ASSERT_NULL(pen.linked_mob_ref, "Pen still referenced the former holosynth after species loss")
	TEST_ASSERT_NULL(pen.GetComponent(/datum/component/holoray_trail), "Holoray trail persisted after species loss")

	// A scanline refresh queued by damage just before the species change must not
	// re-add the mask after the mob is no longer a holosynth.
	species.refresh_scanline(holo)
	TEST_ASSERT_NULL(holo.get_filter(HOLOSYNTH_SCANLINE_FILTER_ID), "Stale holosynth species datum re-added the scanline after species loss")
