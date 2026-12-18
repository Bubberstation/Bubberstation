/// Tests the lifecycle of the Dr. Moffson Antivirus scan.
/datum/unit_test/moffson_antivirus

/datum/unit_test/moffson_antivirus/Run()
	var/mob/dead/observer/fake_ghost = allocate(__IMPLIED_TYPE__) // the AI must be passed a mob in /new
	var/mob/living/silicon/ai/ai = allocate(/mob/living/silicon/ai, run_loc_floor_top_right, fake_ghost)
	var/obj/machinery/computer/aifixer/machine = allocate(/obj/machinery/computer/aifixer, run_loc_floor_bottom_left)

	// A scan registers itself and considers the AI scannable while it is inside the machine.
	ai.forceMove(machine)
	machine.moffson_scan = new /datum/moffson_scan(ai, machine)
	TEST_ASSERT(machine.moffson_scan.is_target_contained(), "a scan should consider its target contained while the AI is inside the machine")

	// A plain scan tick should not end the scan, even if Dr. Moffson finds "malware"
	// (the prompt resolves as a refusal, since the test AI has no client).
	machine.moffson_scan.scan_tick()
	TEST_ASSERT(machine.moffson_scan.active, "a scan tick should not end the scan")

	// If the AI is removed from the machine (e.g. downloaded to an intelliCard), the scan should cancel itself.
	ai.forceMove(run_loc_floor_top_right)
	machine.moffson_scan.tick()
	TEST_ASSERT(!machine.get_moffson_scan(machine), "the scan should remove itself when the AI leaves the machine")

	// A scan that runs out of ticks should conclude on its own and clean up.
	ai.forceMove(machine)
	machine.moffson_scan = new /datum/moffson_scan(ai, machine)
	machine.moffson_scan.ticks_remaining = 0
	machine.moffson_scan.tick()
	TEST_ASSERT(!machine.get_moffson_scan(machine), "the scan should remove itself when it runs out of ticks")

	machine.moffson_scan = new /datum/moffson_scan(ai, machine)
	machine.moffson_scan.resolve_defeat()
	TEST_ASSERT(!ai.mind?.has_antag_datum(/datum/antagonist/malf_ai), "resolving defeat without malf status should not give the AI malf status")
	TEST_ASSERT(!machine.get_moffson_scan(machine), "the scan should remove itself after resolving a failed defeat")

	ai.mind_initialize()
	ai.mind.add_antag_datum(new /datum/antagonist/malf_ai(FALSE))
	TEST_ASSERT(ai.mind.has_antag_datum(/datum/antagonist/malf_ai), "the test AI should have malf status before accepting defeat")
	machine.moffson_scan = new /datum/moffson_scan(ai, machine)
	machine.moffson_scan.resolve_defeat()
	TEST_ASSERT(!ai.mind.has_antag_datum(/datum/antagonist/malf_ai), "accepting defeat should remove the AI's malf status")
	TEST_ASSERT(!machine.get_moffson_scan(machine), "the scan should remove itself after removing malf status")
