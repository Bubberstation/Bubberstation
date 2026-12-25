/obj/effect/spawner/random/traders
	name = "trader loot spawner"
	desc = "All trader related spawners go here"
	icon_state = "cash"

//Generic shared spawners
/obj/effect/spawner/random/traders/materials_cheap
	name = "cheap materials spawner"
	icon_state = "cardboard"
	loot = list(
		/obj/item/stack/sheet/mineral/wood{amount = 30},
		/obj/item/stack/sheet/cardboard{amount = 30},
		/obj/item/stack/sheet/mineral/sandstone/thirty,
		/obj/item/stack/sheet/plastic/fifty,
		/obj/item/stack/sheet/mineral/stone{amount = 30},
	)

/obj/effect/spawner/random/traders/materials
	name = "materials spawner"
	icon_state = "metal"
	loot = list(
		/obj/item/stack/sheet/iron/fifty = 5,
		/obj/item/stack/sheet/glass/fifty = 5,
		/obj/item/stack/sheet/mineral/titanium{amount = 15} = 2,
		/obj/item/stack/sheet/mineral/gold{amount = 15} = 15,
		/obj/item/stack/sheet/mineral/silver{amount = 15} = 15,
	)

/obj/effect/spawner/random/traders/materials_rare
	name = "rare materials spawner"
	icon_state = "diamond"
	loot = list(
		/obj/item/stack/sheet/mineral/titanium/fifty = 15,
		/obj/item/stack/sheet/mineral/diamond{amount = 25} = 15,
		/obj/item/stack/sheet/mineral/diamond/fifty = 5,
		/obj/item/stack/sheet/bluespace_crystal{amount = 10} = 5,
		/obj/item/stack/sheet/mineral/uranium/fifty = 15,
		/obj/item/stack/sheet/mineral/plasma/thirty = 15,
		/obj/item/stack/sheet/mineral/plasma/fifty = 5,
		/obj/item/stack/sheet/mineral/gold/fifty = 15,
		/obj/item/stack/sheet/mineral/silver/fifty = 15,
	)

/obj/effect/spawner/random/traders/materials_veryrare
	name = "very rare materials spawner"
	icon_state = "diamond"
	loot = list(
		/obj/item/stack/sheet/mineral/diamond/fifty = 15,
		/obj/item/stack/sheet/bluespace_crystal{amount = 30} = 15,
		/obj/item/stack/sheet/bluespace_crystal/fifty = 8,
		/obj/item/stack/sheet/mineral/plasma/fifty = 15,
		/obj/item/stack/sheet/runed_metal/fifty = 5,
		/obj/item/stack/sheet/mineral/adamantine{amount = 10} = 5,
		/obj/item/stack/sheet/mineral/runite{amount = 5} = 5,
		/obj/item/stack/sheet/mineral/mythril{amount = 5} = 1,
		/obj/item/stack/sheet/mineral/abductor{amount = 30} = 5,
		/obj/item/stack/sheet/mineral/metal_hydrogen{amount = 10} = 3,
		/obj/item/stack/sheet/mineral/zaukerite{amount = 10} = 2,
		/obj/item/stack/telecrystal = 1,
		/obj/item/stack/sheet/telepolycrystal{amount = 10} = 2,
	)

// Cybersun trader, focused on HIGHLY illegal goods. Unlike the BMD, trading with them is basically the equivalent of buying from an uplink, so be cautious!
/obj/effect/spawner/random/traders/cybersun
	name = "Cybersun loot spawner"
	desc = "All cybersun trader related spawners go here"
	icon_state = "esword_dual"

/obj/effect/spawner/random/traders/cybersun/guns
	name = "guns spawner"
	icon_state = "pistol"
	loot = list(
		/obj/item/storage/toolbox/guncase/traitor = 80,
		/obj/item/storage/toolbox/guncase/clandestine = 25,
		/obj/item/storage/toolbox/guncase/skyrat/pistol/opfor/syndie_revolver = 15,
		/obj/item/gun/energy/laser/cybersun = 10,
		/obj/item/storage/toolbox/guncase/revolver = 15,
		/obj/item/gun/energy/modular_laser_rifle = 10,
		/obj/item/storage/toolbox/guncase/goldendeagle = 15,
		/obj/item/weaponcrafting/gunkit/regal_condor = 5,
		/obj/item/storage/toolbox/guncase/bulldog = 1,
		/obj/item/storage/toolbox/guncase/bmsniper = 1,
	)

/obj/effect/spawner/random/traders/cybersun/melee
	name = "melee spawner"
	icon_state = "esword"
	loot = list(
		/obj/item/melee/baton/telescopic = 80,
		/obj/item/pen/edagger = 40,
		/obj/item/melee/energy/sword = 10,
		/obj/item/melee/baton/telescopic/contractor_baton = 6,
		/obj/item/dualsaber = 3,
	)

/obj/effect/spawner/random/traders/cybersun/clothes
	name = "clothes spawner"
	icon_state = "syndicate"
	loot = list(
		/obj/item/clothing/under/syndicate = 70,
		/obj/item/clothing/under/syndicate/skirt = 50,
		/obj/item/clothing/under/syndicate/combat = 30,
		/obj/item/clothing/under/syndicate/sniper = 30,
		/obj/item/clothing/under/syndicate/skyrat/overalls = 30,
		/obj/item/clothing/under/syndicate/skyrat/overalls/skirt = 30,
		/obj/item/clothing/under/syndicate/skyrat/tactical = 30,
		/obj/item/clothing/under/syndicate/skyrat/tactical/skirt = 30,
		/obj/item/clothing/under/syndicate/camo = 30,
		/obj/item/clothing/mask/gas/syndicate = 25,
		/obj/item/clothing/mask/gas/sechailer/syndicate = 25,
		/obj/item/clothing/under/syndicate/scrubs = 20,
		/obj/item/clothing/under/syndicate/bloodred/sleepytime = 10,
		/obj/item/storage/backpack/duffelbag/syndie/maid = 5,
		/obj/item/storage/box/syndimaid = 1,
	)

/obj/effect/spawner/random/traders/cybersun/armor
	name = "armor spawner"
	icon_state = "riot_armor"
	loot = list(
		/obj/item/clothing/suit/armor/bulletproof = 70,
		/obj/item/clothing/head/helmet/alt = 70,
		/obj/item/clothing/suit/hooded/wintercoat/skyrat/syndicate = 35,
		/obj/item/clothing/suit/toggle/jacket/zubber/bomber/syndicate = 35,
		/obj/item/clothing/gloves/combat = 30,
		/obj/item/clothing/gloves/tackler/combat/insulated = 25,
		/obj/item/clothing/shoes/combat = 30,
		/obj/item/clothing/shoes/combat/coldres = 25,
		/obj/item/storage/box/syndie_kit/space_suit = 20,
		/obj/item/storage/box/syndibunny = 15,
		/obj/item/storage/box/syndimaid = 15,
		/obj/item/mod/control/pre_equipped/empty/syndicate = 8,
		/obj/item/mod/control/pre_equipped/empty/elite = 2,
		/obj/item/mod/control/pre_equipped/traitor = 1,
		/obj/item/mod/control/pre_equipped/infiltrator = 1,
		/obj/item/mod/control/pre_equipped/traitor_elite = 1,
	)

/obj/effect/spawner/random/traders/cybersun/misc
	name = "misc spawner"
	icon_state = "loot"
	loot = list(
		/obj/item/card/id/advanced/chameleon/black = 15,
		/obj/item/card/id/advanced/chameleon = 13,
		/obj/item/card/id/advanced/chameleon/elite/black = 5,
		/obj/item/card/id/advanced/chameleon/elite = 3,
		/obj/item/encryptionkey/syndicate = 8,
		/obj/item/radio/headset/syndicate/alt = 7,
		/obj/item/disk/computer/syndicate/camera_app = 8,
		/obj/item/storage/backpack/satchel/flat/empty = 20,
		/obj/item/jammer = 10,
		/obj/item/storage/belt/military = 10,
		/obj/item/soap/syndie = 30,
		/obj/item/storage/medkit/tactical_lite = 30,
		/obj/item/storage/medkit/surgery_syndie = 20,
		/obj/item/storage/medkit/tactical = 25,
		/obj/item/implantcase/weapons_auth = 20,
		/obj/item/toy/cards/deck/syndicate = 25,
		/obj/item/storage/fancy/cigarettes/cigpack_syndicate = 35,
		/obj/item/storage/box/syndie_kit/poster_box = 20,
		/obj/item/traitor_spraycan = 10,
		/obj/item/sign/flag/syndicate = 20,
		/obj/item/storage/toolbox/syndicate = 25,
		/obj/item/toy/plush/nukeplushie = 30,
		/obj/item/toy/balloon/syndicate = 15,
	)

// Donk Co. trader, focused on all sorts of silly and whimsical Donk Co. products.
/obj/effect/spawner/random/traders/donkco
	name = "Donk Co. loot spawner"
	desc = "All donk co. trader related spawners go here"
	icon_state = "donkpocket_single"

/obj/effect/spawner/random/traders/donkco/guns
	name = "guns spawner"
	icon_state = "pistol"
	loot = list(
		/obj/item/gun/ballistic/automatic/pistol/toy = 80,
		/obj/item/gun/ballistic/shotgun/toy = 50,
		/obj/item/gun/ballistic/automatic/toy = 40,
		/obj/item/gun/ballistic/shotgun/toy/crossbow = 25,
		/obj/item/gun/ballistic/automatic/c20r/toy/unrestricted = 30,
		/obj/item/gun/ballistic/automatic/l6_saw/toy/unrestricted = 25,
		/obj/item/gun/ballistic/automatic/pistol/toy/riot = 10,
		/obj/item/gun/ballistic/shotgun/toy/crossbow/riot = 10,
		/obj/item/gun/ballistic/shotgun/toy/riot = 10,
		/obj/item/gun/ballistic/automatic/toy/riot = 10,
		/obj/item/gun/ballistic/automatic/c20r/toy/unrestricted/riot = 10,
		/obj/item/gun/ballistic/automatic/l6_saw/toy/unrestricted/riot = 10,
		/obj/item/gun/ballistic/shotgun/musket = 15,
		/obj/item/gun/ballistic/rifle/boltaction/donkrifle = 15,
		/obj/item/storage/toolbox/emergency/turret/mag_fed/toy/pre_filled = 20,
		/obj/item/gun/ballistic/automatic/pistol/toy/riot/clandestine = 1,
	)

/obj/effect/spawner/random/traders/donkco/melee
	name = "melee spawner"
	icon_state = "esword"
	loot = list(
		/obj/item/foam_baton = 50,
		/obj/item/foam_baton/sword = 40,
		/obj/item/toy/sword = 50,
		/obj/item/dualsaber/toy = 50,
		/obj/item/toy/foamblade = 40,
		/obj/item/foam_baton/sword/traitor = 10,
		/obj/item/spear/pillow = 10,
		/obj/item/shield/mattress = 10,
	)

/obj/effect/spawner/random/traders/donkco/food
	name = "food spawner"
	icon_state = "soup"
	loot = list(
		/obj/item/food/ready_donk/country_chicken = 15,
		/obj/item/food/ready_donk/donkhiladas = 15,
		/obj/item/food/ready_donk/donkrange_chicken = 15,
		/obj/item/food/ready_donk/mac_n_cheese = 15,
		/obj/item/food/ready_donk/nachos_grandes = 15,
		/obj/item/food/ready_donk/salisbury_steak = 15,
		/obj/effect/spawner/random/food_or_drink/donkpockets = 50,
		/obj/item/reagent_containers/condiment/donksauce = 10,
		/obj/item/food/pizza/donkpocket = 25,
	)

/obj/effect/spawner/random/traders/donkco/ammo
	name = "ammo spawner"
	icon_state = "rubbershot"
	loot = list(
		/obj/item/ammo_box/magazine/toy/pistol = 30,
		/obj/item/ammo_box/magazine/toy/smg = 30,
		/obj/item/ammo_box/magazine/toy/smgm45 = 30,
		/obj/item/ammo_box/magazine/toy/pistol/riot = 10,
		/obj/item/ammo_box/magazine/toy/smg/riot = 10,
		/obj/item/ammo_box/magazine/toy/smgm45/riot = 10,
		/obj/item/ammo_box/foambox = 50,
		/obj/item/ammo_box/foambox/riot = 20,
		/obj/item/mod/module/recycler/donk/safe = 25,
		/obj/item/mod/module/recycler/donk = 10,
		/obj/item/ammo_box/advanced/s12gauge/donk = 5,
	)

/obj/effect/spawner/random/traders/donkco/misc
	name = "misc spawner"
	icon_state = "loot"
	loot = list(
		/obj/item/storage/box/fakesyndiesuit = 15,
		/obj/item/clothing/under/rank/centcom/officer/replica = 25,
		/obj/item/clothing/under/rank/centcom/officer_skirt/replica = 25,
		/obj/item/stack/tile/carpet/donk/thirty = 10,
		/obj/item/storage/fish_case/donkfish = 10,
		/obj/item/clothing/under/syndicate/tacticool = 25,
		/obj/item/clothing/under/syndicate/tacticool/skirt = 25,
		/obj/item/storage/belt/military/snack = 20,
		/obj/item/toy/balloon/arrest = 25,
		/obj/item/pinata/donk = 20,
		/obj/item/toy/plush/donkpocket = 25,
		/obj/item/vending_refill/donksnackvendor = 10,
		/obj/item/vending_refill/donksoft = 10,
		/obj/item/card/emagfake = 10,
		/obj/item/toy/cards/deck/syndicate = 5,
	)

// Vítězství trader, focused on all sorts Pan-Slavic goodies.
/obj/effect/spawner/random/traders/vitezstvi
	name = "Vitezstvi loot spawner"
	desc = "All Vitezstvi trader related spawners go here"
	icon_state = "beer"

/obj/effect/spawner/random/traders/vitezstvi/guns
	name = "guns spawner"
	icon_state = "pistol"
	loot = list(
		/obj/item/gun/ballistic/rifle/boltaction = 80,
		/obj/item/gun/ballistic/rifle/boltaction/prime = 50,
		/obj/item/gun/ballistic/rifle/boltaction/sporterized = 30,
		/obj/item/gun/ballistic/rifle/boltaction/lionhunterlarp = 15,
		/obj/item/gun/ballistic/automatic/lanca = 25,
		/obj/item/gun/ballistic/automatic/wylom = 15,
		/obj/item/gun/ballistic/automatic/miecz = 30,
		/obj/item/gun/ballistic/revolver/shotgun_revolver = 15,
		/obj/item/gun/ballistic/automatic/pistol = 10,
		/obj/item/gun/ballistic/automatic/lanca/jastrzab = 5,
		/obj/item/gun/ballistic/revolver/aniolek = 5,
	)

/obj/effect/spawner/random/traders/vitezstvi/melee
	name = "melee spawner"
	icon_state = "esword"
	loot = list(
		/obj/item/melee/baton/telescopic = 80,
		/obj/item/knife/combat = 50,
		/obj/item/melee/energy/sword/opor = 10,
	)

/obj/effect/spawner/random/traders/vitezstvi/clothes
	name = "clothes spawner"
	icon_state = "costume"
	loot = list(
		/obj/item/clothing/under/syndicate/rus_army/cin_surplus/random_color = 70,
		/obj/item/storage/belt/military/cin_surplus/random_color = 50,
		/obj/item/storage/backpack/industrial/cin_surplus/random_color = 30,
		/obj/item/clothing/mask/gas/hecu2 = 30,
		/obj/item/clothing/under/colonial/nri_police = 30,
		/obj/item/clothing/neck/cloak/colonial/nri_police = 30,
		/obj/item/clothing/mask/gas/nri_police = 30,
		/obj/item/clothing/gloves/tackler/combat = 15,
		/obj/item/clothing/gloves/color/black/expeditionary_corps = 25,
		/obj/item/clothing/gloves/latex/nitrile/expeditionary_corps = 25,
		/obj/item/clothing/gloves/chief_engineer/expeditionary_corps = 20,
	)

/obj/effect/spawner/random/traders/vitezstvi/armor
	name = "armor spawner"
	icon_state = "riot_armor"
	loot = list(
		/obj/item/clothing/head/helmet/cin_surplus_helmet/random_color = 50,
		/obj/item/clothing/suit/armor/vest/cin_surplus_vest = 50,
		/obj/item/clothing/head/helmet/nri_police = 40,
		/obj/item/clothing/suit/armor/vest/nri_police = 40,
		/obj/item/clothing/shoes/combat/expeditionary_corps = 30,
		/obj/item/clothing/head/helmet/space/voskhod = 30,
		/obj/item/clothing/suit/space/voskhod = 30,
		/obj/item/clothing/head/beret/szot_surplus = 15,
		/obj/item/mod/control/pre_equipped/voskhod = 20,
		/obj/item/mod/control/pre_equipped/frontline/surplus = 10,
		/obj/item/mod/control/pre_equipped/policing = 8,
		/obj/item/mod/control/pre_equipped/frontline = 5,
	)

/obj/effect/spawner/random/traders/vitezstvi/ammo
	name = "ammo spawner"
	icon_state = "buckshot"
	loot = list(
		/obj/item/ammo_box/magazine/lanca = 20,
		/obj/item/ammo_box/magazine/lanca/extended = 10,
		/obj/item/ammo_box/magazine/wylom = 15,
		/obj/item/ammo_box/magazine/miecz = 15,
		/obj/item/storage/toolbox/ammobox/strilka310 = 15,
		/obj/item/storage/toolbox/ammobox/strilka310/surplus = 25,
		/obj/item/ammo_box/magazine/m9mm = 20,
		/obj/item/ammo_box/c9mm = 10,
	)

/obj/effect/spawner/random/traders/vitezstvi/misc
	name = "misc spawner"
	icon_state = "loot"
	loot = list(
		/obj/item/modular_computer/pda/expeditionary_corps = 15,
		/obj/item/sign/flag/nri = 15,
		/obj/item/storage/box/colonial_rations = 15,
		/obj/item/ammo_box/magazine/recharge/plasma_battery = 10,
		/obj/item/gun/ballistic/automatic/pistol/plasma_marksman = 5,
		/obj/item/gun/ballistic/automatic/pistol/plasma_thrower = 5,
		/obj/item/reagent_containers/cup/glass/bottle/vodka = 5,
		/obj/item/reagent_containers/cup/glass/bottle/vodka/badminka = 5,
		/obj/item/reagent_containers/hypospray/medipen/deforest/halobinin = 10,
	)

// Sol Defense Imports trader, focused on all sorts of goodies from Terra.
/obj/effect/spawner/random/traders/sol
	name = "Sol loot spawner"
	desc = "All Sol Defense trader related spawners go here"
	icon_state = "beer"

/obj/effect/spawner/random/traders/sol/guns
	name = "guns spawner"
	icon_state = "pistol"
	loot = list(
		/obj/item/storage/toolbox/guncase/skyrat/pistol/trappiste_small_case/wespe = 80,
		/obj/item/storage/toolbox/guncase/skyrat/pistol/trappiste_small_case/eland = 40,
		/obj/item/storage/toolbox/guncase/skyrat/pistol/trappiste_small_case/takbok = 25,
		/obj/item/storage/toolbox/guncase/skyrat/carwo_large_case/sindano = 50,
		/obj/item/gun/ballistic/shotgun/riot/sol = 40,
		/obj/item/gun/ballistic/shotgun/riot/sol/lesslethal = 20,
		/obj/item/gun/ballistic/automatic/sol_rifle = 20,
		/obj/item/gun/ballistic/automatic/sol_rifle/marksman = 20,
		/obj/item/gun/ballistic/automatic/sol_rifle/machinegun = 10,
		/obj/item/gun/ballistic/automatic/pistol/sol/evil = 70,
		/obj/item/storage/toolbox/guncase/skyrat/carwo_large_case/sindano/evil = 40,
		/obj/item/gun/ballistic/shotgun/riot/sol/evil = 30,
	)

/obj/effect/spawner/random/traders/sol/melee
	name = "melee spawner"
	icon_state = "esword"
	loot = list(
		/obj/item/melee/baton = 80,
		/obj/item/melee/baton/telescopic = 40,
		/obj/item/knife/combat = 40,
		/obj/item/storage/belt/bowie_sheath = 30,
	)

/obj/effect/spawner/random/traders/sol/armor
	name = "armor spawner"
	icon_state = "riot_armor"
	loot = list(
		/obj/item/clothing/under/sol_peacekeeper = 70,
		/obj/item/clothing/suit/armor/sf_peacekeeper = 50,
		/obj/item/clothing/suit/armor/sf_hardened = 30,
		/obj/item/clothing/suit/armor/sf_sacrificial = 30,
		/obj/item/clothing/head/helmet/sf_peacekeeper = 30,
		/obj/item/clothing/head/helmet/toggleable/sf_hardened = 30,
		/obj/item/clothing/head/helmet/sf_sacrificial = 30,
		/obj/item/sacrificial_face_shield = 15,
		/obj/item/clothing/suit/armor/vest/det_suit/terra = 15,
	)

/obj/effect/spawner/random/traders/sol/ammo
	name = "ammo spawner"
	icon_state = "buckshot"
	loot = list(
		/obj/item/ammo_box/c35sol = 20,
		/obj/item/ammo_box/c35sol/incapacitator = 20,
		/obj/item/ammo_box/c35sol/ripper = 10,
		/obj/item/ammo_box/c40sol = 20,
		/obj/item/ammo_box/c40sol/fragmentation = 10,
		/obj/item/ammo_box/c40sol/incendiary = 10,
		/obj/item/ammo_box/c40sol/pierce = 10,
		/obj/item/ammo_box/magazine/c35sol_pistol/starts_empty = 30,
		/obj/item/ammo_box/magazine/c35sol_pistol/stendo/starts_empty = 20,
		/obj/item/ammo_box/magazine/c40sol_rifle/standard/starts_empty = 30,
		/obj/item/ammo_box/magazine/c40sol_rifle/drum/starts_empty = 20,
		/obj/item/ammo_box/c585trappiste = 20,
		/obj/item/ammo_box/c585trappiste/hollowpoint = 10,
		/obj/item/ammo_box/c585trappiste/incapacitator = 10,
		/obj/item/ammo_box/magazine/c585trappiste_pistol/spawns_empty = 30,
		/obj/item/ammo_box/advanced/s12gauge/buckshot = 15,
		/obj/item/ammo_box/advanced/s12gauge = 10,
		/obj/item/ammo_box/advanced/s12gauge/bean = 15,
		/obj/item/ammo_box/advanced/s12gauge/rubber = 10,
	)

/obj/effect/spawner/random/traders/sol/misc
	name = "misc spawner"
	icon_state = "loot"
	loot = list(
		/obj/item/food/rationpack = 15,
		/obj/item/sign/flag/terragov = 15,
		/obj/item/storage/belt/military = 15,
		/obj/item/storage/cans/sixbeer = 10,
		/obj/item/grenade/frag = 5,
		/obj/item/storage/box/flashbangs = 20,
		/obj/item/storage/box/stingbangs = 20,
		/obj/item/gun/ballistic/rifle/stingballer = 5,
	)

// Nakamura trader, focused on all sorts of modsuit and engineering goodies.
/obj/effect/spawner/random/traders/engineering
	name = "Nakamura loot spawner"
	desc = "All Nakamura Engineering trader related spawners go here"
	icon_state = "wrench"

/obj/effect/spawner/random/traders/engineering/modsuits
	name = "modsuits spawner"
	icon_state = "suit"
	loot = list(
		/obj/item/mod/control/pre_equipped/civilian = 40,
		/obj/item/mod/control/pre_equipped/frontier_colonist = 40,
		/obj/item/mod/control/pre_equipped/engineering = 30,
		/obj/item/mod/control/pre_equipped/medical = 30,
		/obj/item/mod/control/pre_equipped/security = 30,
		/obj/item/mod/control/pre_equipped/atmospheric = 30,
		/obj/item/mod/control/pre_equipped/loader = 20,
		/obj/item/mod/control/pre_equipped/mining = 20,
		/obj/item/mod/control/pre_equipped/advanced = 10,
		/obj/item/mod/control/pre_equipped/rescue = 10,
		/obj/item/mod/control/pre_equipped/research = 7,
		/obj/item/mod/control/pre_equipped/safeguard = 7,
		/obj/item/mod/control/pre_equipped/empty/elite = 1,
	)

/obj/effect/spawner/random/traders/engineering/modules
	name = "modules spawner"
	icon_state = "vending_restock"
	loot = list(
		/obj/item/mod/module/jetpack = 40,
		/obj/item/mod/module/jetpack/advanced = 30,
		/obj/item/mod/module/jump_jet = 25,
		/obj/item/mod/module/holster = 30,
		/obj/item/mod/module/auto_doc = 25,
		/obj/item/mod/module/emp_shield = 30,
		/obj/item/mod/module/emp_shield/advanced = 20,
		/obj/item/mod/module/rad_protection = 30,
		/obj/item/mod/module/shove_blocker = 5,
		/obj/item/mod/module/medbeam = 5,
		/obj/item/mod/module/energy_shield/prototype = 5,
		/obj/item/mod/module/storage/holding/prebuilt = 5,
		/obj/item/mod/module/anomaly_locked/antigrav/prebuilt = 5,
		/obj/item/mod/module/anomaly_locked/teleporter/prebuilt = 2,
		/obj/item/mod/module/anomaly_locked/kinesis/prebuilt = 2,
		/obj/item/mod/module/energy_shield = 1,
	)

/obj/effect/spawner/random/traders/engineering/tools
	name = "tools spawner"
	icon_state = "wrench"
	loot = list(
		/obj/item/storage/belt/utility/full/powertools = 30,
		/obj/item/storage/belt/utility/full/powertools/rcd = 25,
		/obj/item/storage/belt/utility/full/powertools/ircd = 15,
		/obj/item/crowbar/red/caravan = 10,
		/obj/item/screwdriver/caravan = 10,
		/obj/item/wirecutters/caravan = 10,
		/obj/item/wrench/caravan = 10,
		/obj/item/multitool/advanced = 10,
		/obj/item/screwdriver/power/protonitrate = 5,
		/obj/item/crowbar/power/protonitrate = 5,
		/obj/item/weldingtool/experimental/protonitrate = 5,
	)

/obj/effect/spawner/random/traders/engineering/misc
	name = "misc spawner"
	icon_state = "loot"
	loot = list(
		/obj/item/clothing/mask/gas/welding = 30,
		/obj/item/clothing/head/utility/hardhat/welding = 25,
		/obj/item/clothing/head/utility/hardhat/welding/white = 15,
		/obj/item/clothing/head/utility/hardhat/welding/orange = 10,
		/obj/item/clothing/head/helmet/elder_atmosian = 10,
		/obj/item/clothing/suit/armor/elder_atmosian = 10,
		/obj/item/storage/medkit/robotic_repair/preemo/stocked = 15,
		/obj/item/mod/core/standard = 15,
		/obj/item/storage/box/rcd_ammo = 15,
		/obj/item/rcd_upgrade/cooling = 15,
		/obj/item/rcd_upgrade/anti_interrupt = 15,
		/obj/item/stack/sheet/mineral/metal_hydrogen{amount = 20} = 5,
		/obj/item/stack/sheet/mineral/zaukerite{amount = 20} = 5
	)

// DeForest trader, focused on a great variety of medical goods.
/obj/effect/spawner/random/traders/medical
	name = "DeForest loot spawner"
	desc = "All Deforest trader related spawners go here"
	icon_state = "medkit"

/obj/effect/spawner/random/traders/medical/guns
	name = "guns spawner"
	icon_state = "pistol"
	loot = list(
		/obj/item/gun/energy/cell_loaded/medigun/standard = 80,
		/obj/item/gun/energy/cell_loaded/medigun/upgraded = 40,
		/obj/item/gun/energy/cell_loaded/medigun/cmo = 15,
		/obj/item/gun/medbeam/afad = 50,
		/obj/item/gun/medbeam = 15,
		/obj/item/mod/module/medbeam = 15,
		/obj/item/gun/syringe = 20,
		/obj/item/gun/syringe/rapidsyringe = 20,
		/obj/item/gun/chem = 10,
	)

/obj/effect/spawner/random/traders/medical/cells
	name = "medicells spawner"
	icon_state = "rubbershot"
	loot = list(
		/obj/item/weaponcell/medical/tier_3/brute = 50,
		/obj/item/weaponcell/medical/tier_3/burn = 50,
		/obj/item/weaponcell/medical/tier_3/oxygen = 40,
		/obj/item/weaponcell/medical/tier_3/toxin = 40,
		/obj/item/weaponcell/medical/utility/clotting = 30,
		/obj/item/weaponcell/medical/utility/temperature = 30,
		/obj/item/weaponcell/medical/utility/body_teleporter = 30,
		/obj/item/weaponcell/medical/utility/relocation = 20,
		/obj/item/weaponcell/medical/utility/bed = 10,
		/obj/item/weaponcell/medical/utility/salve = 10,
		/obj/item/weaponcell/medical/utility/relocation/upgraded = 5,
	)

/obj/effect/spawner/random/traders/medical/medicine
	name = "medicine spawner"
	icon_state = "medkit"
	loot = list(
		/obj/item/storage/medkit/regular = 50,
		/obj/item/storage/medkit/brute = 40,
		/obj/item/storage/medkit/fire = 40,
		/obj/item/storage/medkit/toxin = 40,
		/obj/item/storage/medkit/o2 = 40,
		/obj/item/storage/medkit/advanced = 25,
		/obj/item/storage/medkit/robotic_repair/preemo/stocked = 25,
		/obj/item/storage/medkit/tactical_lite = 20,
		/obj/item/storage/medkit/tactical = 15,
		/obj/item/storage/medkit/tactical/premium = 5,
		/obj/item/storage/medkit/frontier/stocked = 10,
		/obj/item/storage/medkit/combat_surgeon/stocked = 10,
		/obj/item/storage/backpack/duffelbag/deforest_medkit/stocked = 15,
		/obj/item/storage/backpack/duffelbag/deforest_paramedic/stocked = 15,
		/obj/item/storage/backpack/duffelbag/deforest_surgical/stocked = 15,
		/obj/item/vending_refill/medical_deforest = 30,
	)

/obj/effect/spawner/random/traders/medical/gear
	name = "gear spawner"
	icon_state = "scalpel"
	loot = list(
		/obj/item/surgery_tray/full = 20,
		/obj/item/surgery_tray/full/advanced = 10,
		/obj/item/mod/control/pre_equipped/medical = 40,
		/obj/item/mod/control/pre_equipped/rescue = 5,
		/obj/item/healthanalyzer/advanced = 20,
		/obj/item/retractor/advanced = 15,
		/obj/item/scalpel/advanced = 15,
		/obj/item/cautery/advanced = 15,
		/obj/item/blood_filter/advanced = 15,
		/obj/item/surgical_processor = 10,
		/obj/item/mod/module/surgical_processor = 15,
		/obj/item/mod/module/defibrillator = 15,
		/obj/item/mod/module/organizer = 15,
		/obj/item/mod/module/thread_ripper = 15,
		/obj/item/reagent_containers/medigel/synthflesh = 15,
		/obj/item/clothing/glasses/hud/health/night/science = 20,
	)

// Tech trader, focused on rare technologies, recipes, or equipment.
/obj/effect/spawner/random/traders/tech
	name = "Tech loot spawner"
	desc = "All Tech trader related spawners go here"
	icon_state = "disk"

/obj/effect/spawner/random/traders/tech/guns
	name = "guns spawner"
	icon_state = "pistol"
	loot = list(
		/obj/item/gun/energy/floragun = 10,
		/obj/item/gun/energy/alien = 10,
		/obj/item/gun/energy/alien/astrum = 1,
		/obj/item/gun/energy/alien/zeta = 1,
		/obj/item/gun/ballistic/rifle/boltaction/pipegun/pistol/prime = 20,
		/obj/item/gun/ballistic/rifle/boltaction/pipegun/prime = 20,
		/obj/item/gun/energy/disabler/smoothbore/prime = 20,
		/obj/item/gun/energy/laser/musket/prime = 20,
		/obj/item/gun/energy/photon = 15,
		/obj/item/gun/energy/tesla_cannon = 10,
		/obj/item/gun/energy/ionrifle/carbine = 5,
		/obj/item/gun/energy/laser/xray = 5,
	)

/obj/effect/spawner/random/traders/tech/recipes
	name = "recipes spawner"
	icon_state = "book"
	loot = list(
		/obj/item/book/granter/crafting_recipe/dusting/laser_musket_prime = 25,
		/obj/item/book/granter/crafting_recipe/dusting/pipegun_prime = 25,
		/obj/item/book/granter/crafting_recipe/dusting/smoothbore_disabler_prime = 10,
		/obj/item/book/granter/crafting_recipe/stunstaff_prime = 15,
		/obj/item/book/granter/crafting_recipe/donk_secret_recipe = 5,
		/obj/item/book/granter/crafting_recipe/cooking_sweets_101 = 5,
	)

/obj/effect/spawner/random/traders/tech/science
	name = "science spawner"
	icon_state = "disk"
	loot = list(
		/obj/item/assembly/signaler/anomaly/bioscrambler = 10,
		/obj/item/assembly/signaler/anomaly/bluespace = 10,
		/obj/item/assembly/signaler/anomaly/dimensional = 10,
		/obj/item/assembly/signaler/anomaly/ectoplasm = 10,
		/obj/item/assembly/signaler/anomaly/flux = 10,
		/obj/item/assembly/signaler/anomaly/grav = 10,
		/obj/item/assembly/signaler/anomaly/hallucination = 10,
		/obj/item/assembly/signaler/anomaly/pyro = 10,
		/obj/item/assembly/signaler/anomaly/vortex = 10,
		/obj/item/assembly/signaler/anomaly/weather = 10,
		/obj/item/disk/design_disk/bepis = 10,
		/obj/item/disk/design_disk/long_range_pda = 5,
		/obj/item/disk/design_disk/knight_gear = 1,
		/obj/item/stack/sheet/mineral/abductor{amount = 20} = 5,
	)

/obj/effect/spawner/random/traders/tech/tools
	name = "tools spawner"
	icon_state = "wrench"
	loot = list(
		/obj/item/crowbar/abductor,
		/obj/item/multitool/abductor,
		/obj/item/screwdriver/abductor,
		/obj/item/weldingtool/abductor,
		/obj/item/wirecutters/abductor,
		/obj/item/wrench/abductor,
		/obj/item/blood_filter/alien,
		/obj/item/bonesetter/alien,
		/obj/item/cautery/alien,
		/obj/item/circular_saw/alien,
		/obj/item/hemostat/alien,
		/obj/item/retractor/alien,
		/obj/item/scalpel/alien,
		/obj/item/surgicaldrill/alien,
	)

// Food trader, focused on producing and selling food, produce, or drinks.
/obj/effect/spawner/random/traders/food
	name = "Food loot spawner"
	desc = "All food trader related spawners go here"
	icon_state = "cake"

/obj/effect/spawner/random/traders/food/gear
	name = "guns spawner"
	icon_state = "wrench"
	loot = list(
		/obj/item/gun/energy/floragun = 40,
		/obj/item/geneshears = 40,
		/obj/item/circuitboard/machine/plantgenes = 30,
		/obj/item/wallframe/frontier_medstation = 20,
		/obj/item/flatpacked_machine/organics_printer = 20,
		/obj/item/circuitboard/machine/biogenerator/food_replicator = 15,
		/obj/item/storage/bag/plants/portaseeder = 30,
		/obj/item/storage/bag/plants/bluespace = 15,
		/obj/item/scythe/tier3 = 30,
		/obj/item/scythe/tier4 = 15,
		/obj/item/circuitboard/machine/biogenerator/lizard_gas_colonial = 5,
		/obj/item/circuitboard/machine/biogenerator/lizard_gas_medvendor = 5,
		/obj/item/circuitboard/machine/biogenerator/lizard_gas_smartfridge = 5,
	)

/obj/effect/spawner/random/traders/food/seeds
	name = "rare seeds spawner"
	icon_state = "seed"
	loot = list(
		/obj/item/seeds/replicapod = 5,
		/obj/item/seeds/runescooper = 1,
		/obj/item/seeds/plasmaplum = 3,
		/obj/item/seeds/titanituber = 2,
		/obj/item/seeds/uraniberry = 2,
		/obj/item/seeds/adamapple = 1,
		/obj/item/seeds/agbergine = 3,
		/obj/item/seeds/aubergine = 3,
		/obj/item/seeds/bananiumberry = 1,
		/obj/item/seeds/bluegemdrupe = 1,
		/obj/item/seeds/dimantis = 2,
		/obj/item/seeds/galaxythistle = 5,
		/obj/item/seeds/gatfruit = 1,
		/obj/item/seeds/firelemon = 1,
		/obj/item/seeds/cotton/durathread = 5,
		/obj/item/seeds/eggplant/eggy = 5,
		/obj/item/seeds/jurlmah = 1,
		/obj/item/seeds/seedling = 3,
		/obj/item/seeds/shand = 1,
		/obj/item/seeds/soya/koi = 5,
		/obj/item/seeds/telriis = 1,
		/obj/item/seeds/surik = 1,
		/obj/item/seeds/thaadra = 1,
		/obj/item/seeds/wheat/meat = 5,
		/obj/item/seeds/nofruit = 2,
		/obj/item/seeds/amauri = 1,
	)
