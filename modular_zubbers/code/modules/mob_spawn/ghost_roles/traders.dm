/*
New "Replacement" for the blackmarket dealer, creating extra roles that are all trader focused.
The original blackmarket trader is included. They'll all share the same accesss (ACCESS_TRADERS) due to only one of them spawning in normally.
*/


// Blackmarket Trader
/obj/effect/mob_spawn/ghost_role/human/traders/blackmarket
	name = "cryogenics pod"
	prompt_name = "a blackmarket dealer"
	desc = "A humming cryo pod. The machine is attempting to wake up its occupant."
	mob_name = "a black market dealer"
	icon = 'icons/obj/machines/sleeper.dmi'
	icon_state = "sleeper"
	mob_species = /datum/species/human
	you_are_text = "You are a black market dealer, with shop set up in Nanotrasen Space."
	flavour_text = "FTU, Independent.. whatever, whoever you are. It doesn't matter out here. \
	You've set up shop in a slightly shady, yet functional little asteroid for your dealings. \
	Explore space, find valuable artifacts and nice loot - and pawn it off to those stooges at NT. \
	Or perhaps more exotic customers are in local space...?"
	important_text = "You are not an antagonist."
	outfit = /datum/outfit/traders/black_market
	spawner_job_path = /datum/job/traders/blackmarket
	quirks_enabled = TRUE
	random_appearance = FALSE
	loadout_enabled = TRUE
	allow_custom_character = ALL


// Cybersun Trader
/obj/effect/mob_spawn/ghost_role/human/traders/cybersun
	name = "cryogenics pod"
	prompt_name = "a cybersun arms dealer"
	desc = "A humming cryo pod. The machine is attempting to wake up its occupant."
	mob_name = "a cybersun arms dealer"
	icon = 'icons/obj/machines/sleeper.dmi'
	icon_state = "sleeper"
	mob_species = /datum/species/human
	you_are_text = "You are a Cybersun arms dealer, who decided to take the risk and shop set up in Nanotrasen Space."
	flavour_text = "You are one of Cybersun's many arms dealers, selling goods and resupplying agents. \
	You've set up shop in a discreet satellite refurbished to look like an Nanotrasen satellite. \
	You've overheard that there might be potential customers in this space, but you'll have to be careful. \
	Do not get caught by Nanotrasen's security force, and avoid any direct confrontations."
	important_text = "While you are Syndicate, you are not an antagonist, your goods are HIGHLY illegal."
	outfit = /datum/outfit/traders/cybersun
	spawner_job_path = /datum/job/traders/cybersun
	quirks_enabled = TRUE
	random_appearance = FALSE
	loadout_enabled = TRUE
	allow_custom_character = ALL


// Donkco Trader
/obj/effect/mob_spawn/ghost_role/human/traders/donkco
	name = "cryogenics pod"
	prompt_name = "a donkco merchant"
	desc = "A humming cryo pod. The machine is attempting to wake up its occupant."
	mob_name = "a donkco merchant"
	icon = 'icons/obj/machines/sleeper.dmi'
	icon_state = "sleeper"
	mob_species = /datum/species/human
	you_are_text = "You are a Donk Co. employee, with shop set up in Nanotrasen Space."
	flavour_text = "You are one of the many severely underpaid employees of Donk Co. \
	You've set up shop in Nanotrasen Space, setting up an official market. \
	Seek out potential customers, and see if there are 'special' customers to peddle goods to. \
	And maybe if you are desperate enough, explore space to find more loot to sell off."
	important_text = "While you are Syndicate, you are not an antagonist."
	outfit = /datum/outfit/traders/donkco
	spawner_job_path = /datum/job/traders/donkco
	quirks_enabled = TRUE
	random_appearance = FALSE
	loadout_enabled = TRUE
	allow_custom_character = ALL


// Vitezstvi Trader
/obj/effect/mob_spawn/ghost_role/human/traders/vitezstvi
	name = "cryogenics pod"
	prompt_name = "a vitezstvi merchant"
	desc = "A humming cryo pod. The machine is attempting to wake up its occupant."
	mob_name = "a vitezstvi merchant"
	icon = 'icons/obj/machines/sleeper.dmi'
	icon_state = "sleeper"
	mob_species = /datum/species/human
	you_are_text = "You are an arms dealer for Vítězství, with shop set up in Nanotrasen Space."
	flavour_text = "You are an Vítězství arm dealer, looking to sell surplus arms for a fortune. \
	You've set up shop in Nanotrasen Space, setting up an official market. \
	Seek out potential customers, get drunk from vodka, and pilot your shuttle regardless. \
	You've heard that Nanotrasen's cargo department especially likes surplus arms."
	important_text = "You are not an antagonist, and are aligned with the NRI/Pan-Slavic Commonwealth."
	outfit = /datum/outfit/traders/vitezstvi
	spawner_job_path = /datum/job/traders/vitezstvi
	quirks_enabled = TRUE
	random_appearance = FALSE
	loadout_enabled = TRUE
	allow_custom_character = ALL


// Sol Trader
/obj/effect/mob_spawn/ghost_role/human/traders/sol
	name = "cryogenics pod"
	prompt_name = "a sol arms dealer"
	desc = "A humming cryo pod. The machine is attempting to wake up its occupant."
	mob_name = "a sol arms dealer"
	icon = 'icons/obj/machines/sleeper.dmi'
	icon_state = "sleeper"
	mob_species = /datum/species/human
	you_are_text = "You are a Sol Defense Imports arms dealer, with shop set up in Nanotrasen Space."
	flavour_text = "You are a Sol Defense Imports arms dealer, looking to sell on the frontier. \
	You've set up shop in Nanotrasen Space, setting up an official market. \
	Seek out potential customers, and try to respect local space law, keep things by the book. \
	If you get into trouble with Nanotrasen's security, you can always try contacting the marshalls..."
	important_text = "You are aligned with TerraGov, and should cooperate with Marshalls above all."
	outfit = /datum/outfit/traders/sol
	spawner_job_path = /datum/job/traders/sol
	quirks_enabled = TRUE
	random_appearance = FALSE
	loadout_enabled = TRUE
	allow_custom_character = ALL


// Nakamura Trader
/obj/effect/mob_spawn/ghost_role/human/traders/nakamura
	name = "cryogenics pod"
	prompt_name = "a nakamura engineering merchant"
	desc = "A humming cryo pod. The machine is attempting to wake up its occupant."
	mob_name = "a nakamura engineering merchant"
	icon = 'icons/obj/machines/sleeper.dmi'
	icon_state = "sleeper"
	mob_species = /datum/species/human
	you_are_text = "You are a Nakamura Engineer, with shop set up in Nanotrasen Space."
	flavour_text = "You are a Nakamura Engineer, looking to make a profit on the frontier. \
	You've built your own shop in Nanotrasen Space, setting up an official market. \
	Sell engineering equipment, take MODSuit commissions, get contracted for construction. \
	Whatever it is you do, make use of your engineering knowledge to make good money."
	important_text = "Nakamura is Nanotrasen's trade partner, avoid harming relations!"
	outfit = /datum/outfit/traders/nakamura
	spawner_job_path = /datum/job/traders/nakamura
	quirks_enabled = TRUE
	random_appearance = FALSE
	loadout_enabled = TRUE
	allow_custom_character = ALL


// DeForest Trader
/obj/effect/mob_spawn/ghost_role/human/traders/deforest
	name = "cryogenics pod"
	prompt_name = "a deforest medical merchant"
	desc = "A humming cryo pod. The machine is attempting to wake up its occupant."
	mob_name = "a deforest medical merchant"
	icon = 'icons/obj/machines/sleeper.dmi'
	icon_state = "sleeper"
	mob_species = /datum/species/human
	you_are_text = "You are a DeForest surgeon, with shop set up in Nanotrasen Space"
	flavour_text = "You are a DeForest surgeon, looking to make a profit on the frontier. \
	You've set up a medbay in Nanotrasen Space, while doubles as a market. \
	Sell medical supplies, and provide surgery for those willing to pay. \
	Whatever it is, turn your medical expertise into profit."
	important_text = "DeForest is Nanotrasen's trade partner, avoid harming relations!"
	outfit = /datum/outfit/traders/deforest
	spawner_job_path = /datum/job/traders/deforest
	quirks_enabled = TRUE
	random_appearance = FALSE
	loadout_enabled = TRUE
	allow_custom_character = ALL


// Tech Trader
/obj/effect/mob_spawn/ghost_role/human/traders/tech
	name = "cryogenics pod"
	prompt_name = "a tech collector merchant"
	desc = "A humming cryo pod. The machine is attempting to wake up its occupant."
	mob_name = "a tech collector merchant"
	icon = 'icons/obj/machines/sleeper.dmi'
	icon_state = "sleeper"
	mob_species = /datum/species/human
	you_are_text = "You are a collector with a penchant for technology, with shop set up in Nanotrasen Space."
	flavour_text = "FTU, Independent.. whatever, whoever you are. It doesn't matter out here. \
	You've set up shop in an alien craft you personally patched up, which is mostly functional. \
	Sell or trade technology, or convert your technological goods to something greater. \
	Explore space, find valuable artifacts and grow your collection."
	important_text = "You are not an antagonist."
	outfit = /datum/outfit/traders/tech
	spawner_job_path = /datum/job/traders/tech
	quirks_enabled = TRUE
	random_appearance = FALSE
	loadout_enabled = TRUE
	allow_custom_character = ALL

// Food Trader
/obj/effect/mob_spawn/ghost_role/human/traders/food
	name = "cryogenics pod"
	prompt_name = "a hydro-pon trader"
	desc = "A humming cryo pod. The machine is attempting to wake up its occupant."
	mob_name = "a hydro-pon trader"
	icon = 'icons/obj/machines/sleeper.dmi'
	icon_state = "sleeper"
	mob_species = /datum/species/human
	you_are_text = "You are a Hydro-Pon Solutions employee, working in Nanotrasen Space."
	flavour_text = "You work for Hydro-Pon Solutions, a company that offers catering on the frontier. \
	You and your coworkers have set up shop, with a hydroponics bay and kitchen ready to go. \
	Sell exotic plants, sell delicious food, maybe even create goods from biomass. \
	Whatever it is, it better be good enough to compete with the station's (usually) free food."
	important_text = "You are not an antagonist."
	outfit = /datum/outfit/traders/food
	spawner_job_path = /datum/job/traders/food
	quirks_enabled = TRUE
	random_appearance = FALSE
	loadout_enabled = TRUE
	allow_custom_character = ALL


//OUTFITS//
/datum/outfit/traders
	name = "Default Trader"
	ears = /obj/item/radio/headset/
	back = /obj/item/storage/backpack/satchel
	backpack_contents = list(
		/obj/item/storage/box/survival = 1,
		/obj/item/crowbar = 1,
		)
	l_pocket = /obj/item/modular_computer/pda/long_range

/datum/outfit/traders/black_market
	name = "Black Market Trader"
	uniform = /obj/item/clothing/under/rank/cargo/tech
	shoes = /obj/item/clothing/shoes/laceup
	id = /obj/item/card/id/advanced/chameleon/black/traders_blackmarket

/datum/outfit/black_market/traders/post_equip(mob/living/carbon/human/shady, visualsOnly)
	handlebank(shady)
	return ..()

/datum/outfit/traders/cybersun
	name = "Cybersun Arms Dealer"
	uniform = /obj/item/clothing/under/syndicate/cybersun
	shoes = /obj/item/clothing/shoes/combat/coldres
	ears = /obj/item/radio/headset/syndicate/alt
	gloves = /obj/item/clothing/gloves/tackler/combat/insulated
	mask = /obj/item/clothing/mask/gas/syndicate/cybersun
	back = /obj/item/mod/control/pre_equipped/traitor_elite
	implants = list(/obj/item/implant/weapons_auth)
	id = /obj/item/card/id/advanced/chameleon/black/cybersun

/datum/outfit/cybersun/traders/post_equip(mob/living/carbon/human/shady, visualsOnly)
	handlebank(shady)
	return ..()

/datum/outfit/traders/donkco
	name = "Donkco Merchant"
	uniform = /obj/item/clothing/under/syndicate
	suit = /obj/item/clothing/suit/hazardvest
	shoes = /obj/item/clothing/shoes/workboots
	ears = /obj/item/radio/headset/syndicate/alt
	gloves = /obj/item/clothing/gloves/combat
	head = /obj/item/clothing/head/utility/hardhat/orange
	glasses = /obj/item/clothing/glasses/meson
	id = /obj/item/card/id/away/donkco

/datum/outfit/traders/vitezstvi
	name = "Vitezstvi Merchant"
	uniform = /obj/item/clothing/under/syndicate/rus_army/cin_surplus/random_color
	belt = /obj/item/storage/belt/military/cin_surplus/random_color
	suit = /obj/item/clothing/suit/armor/vest/cin_surplus_vest
	shoes = /obj/item/clothing/shoes/combat/expeditionary_corps
	gloves = /obj/item/clothing/gloves/combat
	head = /obj/item/clothing/head/helmet/cin_surplus_helmet/random_color
	back = /obj/item/mod/control/pre_equipped/frontline
	id = /obj/item/card/id/advanced/traders/vitezstvi

/datum/outfit/traders/sol
	name = "Sol Arms Dealer"
	uniform = /obj/item/clothing/under/sol_peacekeeper
	mask = /obj/item/clothing/mask/gas/alt
	belt = /obj/item/storage/belt/military/expeditionary_corps
	suit = /obj/item/clothing/suit/armor/sf_sacrificial
	shoes = /obj/item/clothing/shoes/jackboots
	gloves = /obj/item/clothing/gloves/combat
	head = /obj/item/clothing/head/helmet/sf_sacrificial
	back = /obj/item/storage/backpack
	glasses = /obj/item/clothing/glasses/hud/security/sunglasses
	id = /obj/item/card/id/advanced/traders/sol

/datum/outfit/traders/nakamura
	name = "Nakamura Engineering Merchant"
	uniform = /obj/item/clothing/under/rank/engineering/engineer
	belt = /obj/item/storage/belt/utility/full/powertools/ircd
	suit = /obj/item/clothing/suit/armor/vest/blueshirt/skyrat/engineering_guard
	shoes = /obj/item/clothing/shoes/workboots
	gloves = /obj/item/clothing/gloves/color/yellow
	head = /obj/item/clothing/head/utility/hardhat/welding/orange
	back = /obj/item/mod/control/pre_equipped/advanced
	glasses = /obj/item/clothing/glasses/hud/security/sunglasses/guard/engineering
	id = /obj/item/card/id/advanced/traders/nakamura


/datum/outfit/traders/deforest
	name = "DeForest Merchant"
	uniform = /obj/item/clothing/under/sol_emt
	belt = /obj/item/storage/backpack/duffelbag/deforest_medkit/stocked
	suit = /obj/item/clothing/suit/armor/sf_hardened/emt
	shoes = /obj/item/clothing/shoes/jackboots
	gloves = /obj/item/clothing/gloves/latex/nitrile
	head = /obj/item/clothing/head/beret/sec/medical
	back = /obj/item/mod/control/pre_equipped/rescue
	glasses = /obj/item/clothing/glasses/hud/security/sunglasses/guard/medical
	id = /obj/item/card/id/advanced/traders/deforest

/datum/outfit/traders/tech
	name = "Tech Collector Merchant"
	uniform = /obj/item/clothing/under/rank/rnd/research_director
	suit = /obj/item/clothing/suit/toggle/labcoat
	shoes = /obj/item/clothing/shoes/laceup
	gloves = /obj/item/clothing/gloves/latex
	head = /obj/item/clothing/head/beret/sec/science
	back = /obj/item/storage/backpack/science
	glasses = /obj/item/clothing/glasses/hud/security/sunglasses/guard/science
	id = /obj/item/card/id/advanced/chameleon/black/traders_tech

/datum/outfit/traders/food
	name = "Hydro-Pon Solutions Trader"
	uniform = /obj/item/clothing/under/rank/civilian/hydroponics
	belt = /obj/item/storage/belt/plant
	suit = /obj/item/clothing/suit/apron/overalls
	shoes = /obj/item/clothing/shoes/workboots
	gloves = /obj/item/clothing/gloves/botanic_leather
	back = /obj/item/storage/backpack/botany
	glasses = /obj/item/clothing/glasses/sunglasses/reagent
	id = /obj/item/card/id/advanced/traders/food


//IDS//

/obj/item/card/id/advanced/traders
	name = "Generic Trader"
	desc = "An ID card of a trader, you shouldn't be seeing this."
	trim = /datum/id_trim/away/traders

/obj/item/card/id/advanced/chameleon/black/traders_blackmarket
	name = "scuffed ID card"
	desc = "A faded, scuffed, plastic ID card. You can make out the rank \"Deck Crewman\"."
	trim = /datum/id_trim/away/traders/blackmarket

/obj/item/card/id/advanced/chameleon/black/cybersun
	name = "Cybersun ID card"
	desc = "A sleek black ID card, with an official looking \"Cybersun Industries\" written on it."
	trim = /datum/id_trim/away/traders/cybersun

/obj/item/card/id/away/donkco
	name = "Donk Co. Employee ID card"
	desc = "A plastic card that identifies its bearer as an employee of Donk Co. There are electronic chips embedded to communicate with airlocks and other machines."
	icon_state = "card_donk"
	trim = /datum/id_trim/away/traders/donkco

/obj/item/card/id/advanced/traders/vitezstvi
	name = "Vítězství Arms ID card"
	desc = "An ID straight from the Pan-Slavic Commonwealth. Or was it the NRI?"
	icon_state = "card_black"
	trim = /datum/id_trim/away/traders/vitezstvi

/obj/item/card/id/advanced/traders/sol
	name = "Sol Imports Employee ID card"
	desc = "A sleek golden ID straight from TerraGov."
	icon = 'modular_skyrat/master_files/icons/obj/card.dmi'
	icon_state = "card_terragov"
	trim = /datum/id_trim/away/traders/sol

/obj/item/card/id/advanced/traders/nakamura
	name = "Nakamura Engineering ID card"
	desc = "A sleek black ID card from Nakamura Engineering."
	icon_state = "card_black"
	trim = /datum/id_trim/away/traders/nakamura

/obj/item/card/id/advanced/traders/deforest
	name = "Deforest Medical ID card"
	desc = "A sleek silver ID card from DeForest medical company."
	icon_state = "card_silver"
	trim = /datum/id_trim/away/traders/deforest

/obj/item/card/id/advanced/chameleon/black/traders_tech
	name = "scuffed ID card"
	desc = "A faded, scuffed, plastic ID card. You can make out the rank \"Xenoarcheologist\"."
	trim = /datum/id_trim/away/traders/tech

/obj/item/card/id/advanced/traders/food
	name = "Hydro-Pon Solutions ID card"
	desc = "A simple standard issue plastic ID card from Hydro-Pon Solutions."
	trim = /datum/id_trim/away/traders/food


//TRIMS//

/datum/id_trim/away/traders
	access = list(ACCESS_TRADERS)

/datum/id_trim/away/traders/blackmarket
	assignment = "Deck Crewman"

/datum/id_trim/away/traders/cybersun
	assignment = "Cybersun Merchant"
	trim_state = "trim_syndicate"
	department_color = COLOR_SYNDIE_RED
	subdepartment_color = COLOR_CARGO_BROWN
	sechud_icon_state = SECHUD_SYNDICATE
	threat_modifier = 5

/datum/id_trim/away/traders/donkco
	assignment = "Donk Co. Merchant"

/datum/id_trim/away/traders/vitezstvi
	assignment = "Vítězství Merchant"
	trim_icon = 'modular_skyrat/master_files/icons/obj/card.dmi'
	trim_state = "trim_nri"
	department_color = COLOR_OLIVE_GREEN
	subdepartment_color = COLOR_CARGO_BROWN
	sechud_icon_state = "hudvitezstvi"

/datum/id_trim/away/traders/sol
	assignment = "Sol Defense Imports Merchant"

/datum/id_trim/away/traders/nakamura
	assignment = "Nakamura Engineering Merchant"
	trim_state = "trim_stationengineer"
	department_color = COLOR_ENGINEERING_ORANGE
	subdepartment_color = COLOR_CARGO_BROWN
	sechud_icon_state = "hudstationengineer"

/datum/id_trim/away/traders/deforest
	assignment = "DeForest Merchant"
	trim_state = "trim_medicaldoctor"
	department_color = COLOR_MEDICAL_BLUE
	subdepartment_color = COLOR_CARGO_BROWN
	sechud_icon_state = "hudmedicaldoctor"

/datum/id_trim/away/traders/tech
	assignment = "Xenoarcheologist"

/datum/id_trim/away/traders/food
	assignment = "Hydro-Pon Solutions Employee"
	trim_state = "trim_cook"
	department_color = COLOR_SERVICE_LIME
	subdepartment_color = COLOR_CARGO_BROWN
	sechud_icon_state = "hudcook"
