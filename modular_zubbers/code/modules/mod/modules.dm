/obj/item/mod/module/mind_swap
	name = "MOD Neural Transference module"
	desc = "Swaps the MOD wearer's and Assistant AI's neural pathways."
	removable = FALSE
	module_type = MODULE_ACTIVE
	//Who's in control of the wearer's body
	var/ai_control = FALSE
	//Ckey of the original AI
	var/ai_key
	//Ckey of the original wearer
	var/wearer_key
	cooldown_time = 30 SECONDS
	custom_materials = list(
		/datum/material/iron = HALF_SHEET_MATERIAL_AMOUNT,
		/datum/material/diamond = SMALL_MATERIAL_AMOUNT * 5,
	)
/// Various checks for if the necessary conditions are met to allow the module to be activated - Clients present essentially.
/obj/item/mod/module/mind_swap/on_select()
	if(!mod.ai_assistant)
		balloon_alert(mod.wearer, "no AI present")
		return

	if(isnull(mod.wearer.client))
		balloon_alert(mod.ai_assistant, "host is unresponsive")
		return
	//We check here if there is a client for the AI, if not, we check if its a silicon/AI as it could be in a shell. If it is, and it is in a shell, we undeploy the shell and continue.
	if(isnull(mod.ai_assistant.client))
		if(isAI(mod.ai_assistant))
			var/mob/living/silicon/ai/suit_ai = mod.ai_assistant
			if(!suit_ai.deployed_shell)
				balloon_alert(mod.wearer, UNLINT("AI is unresponsive"))
				return
			suit_ai.deployed_shell.undeploy()

	//Sanity check for if the AI is placed in the suit while the suit is powered somehow, this shouldn't happen, but silicons make me sad.
	if(!ai_key)
		ai_key = mod.ai_assistant?.key
	if(!wearer_key)
		wearer_key = mod.wearer.key

	return ..()

/obj/item/mod/module/mind_swap/on_activation()
	swap_minds()

/obj/item/mod/module/mind_swap/on_deactivation(display_message, deleting)
	swap_minds()

///Saves the ckeys of the wearer and the AI so they can be used when swapping minds.
/obj/item/mod/module/mind_swap/on_part_activation()
	ai_key = mod.ai_assistant?.key
	wearer_key = mod.wearer.key
	ai_control = FALSE

///Resets the players when the suit is depowered so they aren't permanently stuck.
/obj/item/mod/module/mind_swap/on_part_deactivation(deleting = FALSE)
	if(wearer_key != mod.wearer.key)
		swap_minds()

/// Does the actual mind swapping here, essentially it ghosts both players out, then places their ckeys in the appropriate locations based on whether ai_control is true or false.
/obj/item/mod/module/mind_swap/proc/swap_minds()
	if(!mod.ai_assistant)
		mod.wearer.ghostize(FALSE)
		mod.ai_assistant.key = ai_key
		return
	mod.wearer.ghostize(FALSE)
	mod.ai_assistant.ghostize(FALSE)
	if(ai_control)
		mod.wearer.key = wearer_key
		mod.ai_assistant.key = ai_key
	else
		mod.wearer.key = ai_key
		mod.ai_assistant.key = wearer_key
	ai_control = !ai_control

