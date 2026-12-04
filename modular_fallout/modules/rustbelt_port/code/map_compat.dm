/**
 * Old map variables used by maps ported from Rustbelt-Reclaimers.
 *
 * Their codebase is an older /tg/ fork, so its maps set some variables that /tg/ has since
 * removed. The map loader errors on any variable it doesn't know, so they are declared here.
 * Ones that still mean something are translated; the rest are kept but unused.
 */

/obj
	/// Old text-based access lists ("1;2;3"). Not translated yet: these doors are unrestricted.
	var/req_access_txt
	var/req_one_access_txt

/obj/structure/table
	var/can_be_unanchored

/obj/machinery/computer/terminal
	/// Which terminal network this belonged to in the source codebase.
	var/termtag

/obj/item/paper
	/// Old way of setting a paper's text from the map.
	var/info

/obj/item/paper/Initialize(mapload)
	. = ..()
	if(info)
		add_raw_text(info)
		info = null
		update_appearance()
