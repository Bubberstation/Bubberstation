/datum/uplink_item/implants/hardlight
	name = "Hardlight Spear Implant"
	desc = "An implant that allows you to summon and control a hardlight spear. \
	Adding additional implants to your body will further refine the spear summoning process, allowing you to control up to 5 spears. \
	Wait a minimum of three seconds between injections. Exact mechanism for spear summoning is classified under Aetherofusion NDA."
	item = /obj/item/storage/box/syndie_kit/imp_hard_spear
	cost = 7

/datum/uplink_item/implants/hardlight/bundle
	name = "Hardlight Spear Implant Bundle"
	desc = "A box containing a total of five hardlight spears. \
	Through the magic of bulk pricing, it is possible to obtain the maximum number of hardlight spear implants for a discounted price. \
	Not to be sold seperately."
	item = /obj/item/storage/box/syndie_kit/imp_hard_spear/bundle
	cost = 25
	purchasable_from = ~(UPLINK_NUKE_OPS | UPLINK_CLOWN_OPS) //So poor nukies don't end up buying this instead of a commanding implant
