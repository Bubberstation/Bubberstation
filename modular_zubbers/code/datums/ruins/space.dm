/datum/map_template/ruin/space/bubber
	prefix = "_maps/RandomRuins/SpaceRuins/bubberstation/"
	cost = 1
	allow_duplicates = FALSE
	ruin_type = ZTRAIT_SPACE_RUINS
	default_area = /area/space

/datum/map_template/ruin/space/bubber/onehalf //Modified from the original ruin. See PR 5983.
	id = "onehalf"
	suffix = "onehalf.dmm"
	name = "Space-Ruin DK Excavator 453"
	description = "An old mining station, at least what's left of it. Despite it's age there's still scavengers picking at the wreckage."

/datum/map_template/ruin/space/bubber/infested_frigate //Modified from the original ruin. See PR 5983.
	id = "infested_frigate"
	suffix = "infested_frigate.dmm"
	name = "Space Ruin SYN-C Brutus"
	description = "This wasn't an outbreak, this was a repelled attack."

// New trader spawns, 'replacing' the usual black market dealer spawn with a much more interesting variety of options.

/datum/map_template/ruin/space/traders
	prefix = "_maps/RandomRuins/SpaceRuins/bubberstation/"
	allow_duplicates = FALSE
	always_place = TRUE

/datum/map_template/ruin/space/bubber/traders/blackmarket
	id = "trader_blackmarket"
	suffix = "trader_blackmarket_bubber.dmm"
	name = "Space-Ruin Black Market"
	description = "The home base of a fairly shady black market dealer."

/datum/map_template/ruin/space/bubber/traders/cybersun
	id = "trader_cybersun"
	suffix = "trader_cybersun_bubber.dmm"
	name = "Space-Ruin Cybersun Market"
	description = "The home base of a very shady arms dealer."

/datum/map_template/ruin/space/bubber/traders/donkco
	id = "trader_donkco"
	suffix = "trader_donkco_bubber.dmm"
	name = "Space-Ruin Donk Co. Market"
	description = "The home base of a whimsical Donk Co. trader."

/datum/map_template/ruin/space/bubber/traders/vitezstvi
	id = "trader_vitezstvi"
	suffix = "trader_vitezstvi_bubber.dmm"
	name = "Space-Ruin Vitezstvi Market"
	description = "The home base of a Vítězství Arms merchant."

/datum/map_template/ruin/space/bubber/traders/sol
	id = "trader_sol"
	suffix = "trader_sol_bubber.dmm"
	name = "Space-Ruin Sol Defense Market"
	description = "The home base of a Sol Defense Imports merchant."

/datum/map_template/ruin/space/bubber/traders/engineering
	id = "trader_engineering"
	suffix = "trader_engineering_bubber.dmm"
	name = "Space-Ruin Nakamura Market"
	description = "The home base of a Nakamura Engineering merchant."

/datum/map_template/ruin/space/bubber/traders/medical
	id = "trader_medical"
	suffix = "trader_medical_bubber.dmm"
	name = "Space-Ruin DeForest Market"
	description = "The home base of an official DeForest medical merchant."

/datum/map_template/ruin/space/bubber/traders/tech
	id = "trader_tech"
	suffix = "trader_tech_bubber.dmm"
	name = "Space-Ruin Tech Market"
	description = "The home base of a collector of technological oddities."

// Had to make up a company for this, to avoid making it TOO specific.
/datum/map_template/ruin/space/bubber/traders/food
	id = "trader_food"
	suffix = "trader_food_bubber.dmm"
	name = "Space-Ruin Hydro-Pon Market"
	description = "The home base of a Hydro-Pon Solutions trader."
