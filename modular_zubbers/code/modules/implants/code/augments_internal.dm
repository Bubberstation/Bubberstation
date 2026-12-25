//BRAIN IMPLANTS

/obj/item/organ/cyberimp/brain/wound_scanner
	name = "internal wound analyzer chip"
	desc = "A simple implanted health monitoring chip to scan for wounds and give treatment instructions, relayed to the brain."
	slot = ORGAN_SLOT_BRAIN_AID
	icon = 'icons/obj/devices/circuitry_n_data.dmi'
	icon_state = "cpu_super"
	w_class = WEIGHT_CLASS_TINY
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT * 0.6, /datum/material/glass = SHEET_MATERIAL_AMOUNT * 0.6, /datum/material/silver = HALF_SHEET_MATERIAL_AMOUNT, /datum/material/gold = HALF_SHEET_MATERIAL_AMOUNT)
	emp_stun_duration = 5
	emp_immobilize_duration = 0
	var/obj/item/healthanalyzer/simple/fakescanner
	COOLDOWN_DECLARE(rescan_timer)

/obj/item/organ/cyberimp/brain/wound_scanner/Initialize(mapload)
	. = ..()
	fakescanner = new /obj/item/healthanalyzer/simple

/obj/item/organ/cyberimp/brain/wound_scanner/on_mob_insert(mob/living/carbon/receiver)
	. = ..()
	RegisterSignal(receiver, COMSIG_CARBON_SELF_CHECK_FOR_INJURIES, PROC_REF(usescanner))

/obj/item/organ/cyberimp/brain/wound_scanner/on_mob_remove(mob/living/carbon/implant_owner)
	. = ..()
	UnregisterSignal(implant_owner, COMSIG_CARBON_SELF_CHECK_FOR_INJURIES)


/obj/item/organ/cyberimp/brain/wound_scanner/proc/usescanner(mob/living/carbon/user, rescan_timer)
	SIGNAL_HANDLER
	if(!COOLDOWN_FINISHED(src, rescan_timer))
		return
	woundscan(owner, owner, fakescanner, simple_scan = TRUE)
	COOLDOWN_START(src, rescan_timer, 15 SECONDS)


/obj/item/organ/cyberimp/brain/comms_signing
	name = "signing digitizer implant"
	desc = "A brain implant that allows the use of sign langauge over comms networks."
	slot = ORGAN_SLOT_BRAIN_AID
	icon = 'icons/obj/devices/circuitry_n_data.dmi'
	icon_state = "cpu_super"
	w_class = WEIGHT_CLASS_TINY
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT * 0.6, /datum/material/glass = SHEET_MATERIAL_AMOUNT * 0.6, /datum/material/silver = HALF_SHEET_MATERIAL_AMOUNT, /datum/material/gold = HALF_SHEET_MATERIAL_AMOUNT)
	emp_stun_duration = 0
	emp_immobilize_duration = 5

/obj/item/organ/cyberimp/brain/comms_signing/on_mob_insert(mob/living/carbon/receiver)
	. = ..()
	add_organ_trait(TRAIT_CAN_SIGN_ON_COMMS)

/obj/item/organ/cyberimp/brain/comms_signing/on_mob_remove(mob/living/carbon/implant_owner)
	. = ..()
	remove_organ_trait(TRAIT_CAN_SIGN_ON_COMMS)

/obj/item/organ/cyberimp/brain/comms_signing/emp_act(severity)
	. = ..()
	if(isnull(owner) || (. & EMP_PROTECT_SELF))
		return
	organ_flags |= ORGAN_FAILING
	var/obj/item/organ/signer_brain = owner.get_organ_by_type(/obj/item/organ/brain)
	signer_brain.apply_organ_damage(20 / severity, maximum = 120)
	to_chat(owner, span_warning("Your signing digitiser fizzles and pops!"))
	remove_organ_trait(TRAIT_CAN_SIGN_ON_COMMS)
