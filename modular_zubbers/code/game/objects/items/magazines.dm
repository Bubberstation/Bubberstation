//The kinds of magazines that you read

/obj/item/magazine
	name = "Generic Magazine"
	desc = "A weekly magazine covering all kinds of topics."
	icon = 'modular_zubbers/icons/obj/magazine.dmi'
	icon_state = "magazine"

	var/opened = FALSE
	var/page_description = "nothing of interest."

/obj/item/magazine/attack_self(mob/user, modifiers)
	. = ..()
	if(opened)
		opened = FALSE
		to_chat(user, span_notice("You close [src]."))
		update_icon_state()
		return

	opened = TRUE
	to_chat(user, span_notice("You open [src]."))
	update_icon_state()
	page_description = tgui_input_text(user, "The page contains...", "What is on the page you opened?", "a completely blank page...", MAX_MESSAGE_LEN, TRUE, FALSE, 0)

/obj/item/magazine/click_alt(mob/user)
	. = ..()
	attack_self(user)
	return CLICK_ACTION_SUCCESS

/obj/item/magazine/examine(mob/user)
	. = ..()
	if(opened)
		. += span_bold("It's opened on a page that contains [page_description]")

/obj/item/magazine/update_icon_state()
	. = ..()
	var/start_icon = initial(icon_state)
	if (opened)
		icon_state = start_icon + "_open"
	else
		icon_state = start_icon





//==============================================
//===== MAGAZINE VARIANTS BELOW ================
//==============================================

/obj/item/magazine/playboy
	name = "Gamegirl Magazine"
	desc = "A magazine featuring erotic photography and various articles covering topics from sex and relationships to politics and culture"
	icon_state = "gamegirl"

/obj/item/magazine/hentai
	name = "Curves Magazine"
	desc = "A magazine of illustrated pornography and erotic works, ranging from narrative comics to pinups. It also contains articles covering art and featuring great drawing advice."
	icon_state = "curves"
