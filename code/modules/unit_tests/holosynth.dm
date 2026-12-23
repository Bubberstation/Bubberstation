/// Basic smoke test for the holosynth species and its projector pen.
/datum/unit_test/holosynth/Run()
	var/mob/living/carbon/human/consistent/holo = allocate(__IMPLIED_TYPE__)
	holo.set_species(/datum/species/synthetic/holosynth)

	TEST_ASSERT(isholosynth(holo), "set_species() did not produce a holosynth")
	TEST_ASSERT(HAS_TRAIT(holo, TRAIT_HOLOSYNTH), "Holosynth is missing TRAIT_HOLOSYNTH")

	var/datum/species/synthetic/holosynth/species = holo.dna.species
	TEST_ASSERT(istype(species), "Species datum is not a holosynth")
	TEST_ASSERT(length(species.get_default_mutant_bodyparts()), "Holosynth has no default mutant bodyparts")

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

	holo.set_species(/datum/species/synthetic)

	TEST_ASSERT(!HAS_TRAIT(holo, TRAIT_HOLOSYNTH), "TRAIT_HOLOSYNTH persisted after leaving the species")
	TEST_ASSERT_NULL(holo.GetComponent(/datum/component/glass_passer/holosynth), "Glass passer persisted after leaving the species")
	TEST_ASSERT_NULL(holo.GetComponent(/datum/component/holographic_nature), "Holographic nature persisted after leaving the species")
	TEST_ASSERT_NULL(holo.GetComponent(/datum/component/leash), "Leash persisted after leaving the species")
