/datum/quirk/chonky_tail
	name = "Chonky Tail"
	desc = "You have a thick, heavy tail. When you move or turn, it sweeps nearby mobs and things aside, flinging them in the direction OPPOSITE to where you moved or looked."
	medical_record_text = "Subject has a thick, muscular tail. Stand back."
	gain_text = span_notice("Your tail swishes behind you, heavy and ready.")
	lose_text = span_notice("Your tail feels oddly light.")
	value = 0
	icon = FA_ICON_DRAGON // is there a real tail icon? a dragon for now cause dragons...
	mail_goodies = list(/obj/item/food/grown/banana)

/datum/quirk/chonky_tail/add(client/client_source)
	. = ..()
	quirk_holder.AddElementTrait(TRAIT_CHONKY_TAIL, QUIRK_TRAIT, /datum/element/chonky_tail)

/datum/quirk/chonky_tail/remove()
	. = ..()
	quirk_holder.RemoveElement(/datum/element/chonky_tail)
