/*
 * Checks synth bleeding (see robotic_slash.dm and synth_blood.dm):
 * 1. A synth without blood (holosynths, highlanders) doesn't die from blood handling.
 * 2. Synths still bleed through the normal blood handling.
 * 3. Synth leak wounds only go on synth limbs that can bleed: not standard robotic prosthetics,
 *    and not synth limbs on organic owners, who shouldn't bleed their blood out through them.
 * 4. Synth leak wounds don't block robotic surgery with organic vessel states.
 */

/// Blood handling must not kill a synth that has no blood. Uses TRAIT_NOBLOOD like holosynths and the highlander claymore.
/datum/unit_test/synth_bloodless_survives

/datum/unit_test/synth_bloodless_survives/Run()
	var/mob/living/carbon/human/species/synth/synth = allocate(/mob/living/carbon/human/species/synth)
	ADD_TRAIT(synth, TRAIT_NOBLOOD, TRAIT_SOURCE_UNIT_TESTS)
	TEST_ASSERT(!CAN_HAVE_BLOOD(synth), "Synth with TRAIT_NOBLOOD can still have blood")
	synth.handle_blood(SSMOBS_DT)
	TEST_ASSERT_NOTEQUAL(synth.stat, DEAD, "Synth with no blood died from handle_blood()")

/// Synths bleed out of leak wounds through the normal blood handling.
/datum/unit_test/synth_bleeds

/datum/unit_test/synth_bleeds/Run()
	SSmobs.pause()
	var/mob/living/carbon/human/species/synth/synth = allocate(/mob/living/carbon/human/species/synth)
	var/obj/item/bodypart/chest/chest = synth.get_bodypart(BODY_ZONE_CHEST)
	TEST_ASSERT(chest.can_bleed(), "Synth chest can't bleed")
	chest.force_wound_upwards(/datum/wound/slash/flesh/synth/severe)
	var/blood_before = synth.get_blood_volume()
	synth.handle_blood(SSMOBS_DT)
	TEST_ASSERT(synth.get_blood_volume() < blood_before, "Synth with a severe leak didn't lose blood from handle_blood()")
	TEST_ASSERT_NOTEQUAL(synth.stat, DEAD, "Synth died from one tick of bleeding")

/datum/unit_test/synth_bleeds/Destroy()
	SSmobs.ignite()
	return ..()

/// Which limbs can roll synth leak wounds.
/datum/unit_test/synth_leak_limbs

/datum/unit_test/synth_leak_limbs/Run()
	var/datum/wound_pregen_data/leak = GLOB.all_wound_pregen_data[/datum/wound/slash/flesh/synth/moderate]

	// Synth limb on a synth: bleeds and can leak
	var/mob/living/carbon/human/species/synth/synth = allocate(/mob/living/carbon/human/species/synth)
	var/obj/item/bodypart/synth_arm = synth.get_bodypart(BODY_ZONE_L_ARM)
	TEST_ASSERT(leak.can_be_applied_to(synth_arm, WOUND_SLASH, random_roll = TRUE), "Synth leak wound can't roll on a synth's own arm")

	// Standard robotic prosthetic on an organic: no leak
	var/mob/living/carbon/human/consistent/prosthetic_human = allocate(/mob/living/carbon/human/consistent)
	var/obj/item/bodypart/arm/left/robot/robot_arm = new
	robot_arm.replace_limb(prosthetic_human)
	TEST_ASSERT(!leak.can_be_applied_to(robot_arm, WOUND_SLASH, random_roll = TRUE), "Synth leak wound can roll on a standard robotic prosthetic")

	// Synth limb on an organic (e.g. cybernetic taur legs): no bleeding and no leak, but it still gets wiring damage
	var/mob/living/carbon/human/consistent/synth_limbed_human = allocate(/mob/living/carbon/human/consistent)
	var/obj/item/bodypart/leg/left/synth/synth_leg = new
	synth_leg.replace_limb(synth_limbed_human)
	TEST_ASSERT(!synth_leg.can_bleed(), "Synth leg on an organic can bleed")
	TEST_ASSERT(!leak.can_be_applied_to(synth_leg, WOUND_SLASH, random_roll = TRUE), "Synth leak wound can roll on an organic's synth leg")
	var/datum/wound_pregen_data/wiring = GLOB.all_wound_pregen_data[/datum/wound/electrical_damage/slash/moderate]
	TEST_ASSERT(wiring.can_be_applied_to(synth_leg, WOUND_SLASH, random_roll = TRUE), "Wiring damage can't roll on an organic's synth leg")

/// Leak wounds use the surgery states robotic surgery uses, so they can't block it.
/datum/unit_test/synth_leak_surgery_states

/datum/unit_test/synth_leak_surgery_states/Run()
	var/mob/living/carbon/human/species/synth/synth = allocate(/mob/living/carbon/human/species/synth)
	var/obj/item/bodypart/chest/chest = synth.get_bodypart(BODY_ZONE_CHEST)
	var/obj/item/bodypart/arm = synth.get_bodypart(BODY_ZONE_L_ARM)

	chest.force_wound_upwards(/datum/wound/slash/flesh/synth/severe)
	TEST_ASSERT(LIMB_HAS_SURGERY_STATE(chest, SURGERY_SKIN_CUT), "Severe synth leak didn't count as an unscrewed shell")
	TEST_ASSERT(!LIMB_HAS_SURGERY_STATE(chest, SURGERY_VESSELS_UNCLAMPED), "Severe synth leak left unclamped vessels, which robotic surgery can't clamp")

	arm.force_wound_upwards(/datum/wound/slash/flesh/synth/critical)
	TEST_ASSERT(LIMB_HAS_SURGERY_STATE(arm, SURGERY_SKIN_OPEN|SURGERY_VESSELS_CLAMPED), "Critical synth leak didn't count as an open hatch")
	TEST_ASSERT(!LIMB_HAS_SURGERY_STATE(arm, SURGERY_VESSELS_UNCLAMPED), "Critical synth leak left unclamped vessels, which robotic surgery can't clamp")
