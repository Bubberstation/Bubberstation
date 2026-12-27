/obj/item/toy/plush/attack_self(mob/user)
	. = ..()
	if(stuffed)
		if(HAS_TRAIT(user, TRAIT_MONOPHOBIA))
			to_chat(user, span_notice("You feel your heart warm up... You don't feel so alone."))

	else
		if(HAS_TRAIT(user, TRAIT_MONOPHOBIA))
			to_chat(user, span_warning("You remember that even stitched companions can't stop the solitude building up inside your heart..."))

/obj/item/toy/plush/chaotic_toaster
	name = "Chaotic toaster"
	desc = "You arent sure if this plushie want a hug, or harvest your organs, or both."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "chaotic_toaster"
	attack_verb_simple = list("beeped", "booped", "pinged")
	squeak_override = list('sound/machines/beep/beep.ogg' = 1)

/obj/item/toy/plush/Synth
	name = "Synth plushie"
	desc = "An adorable stuffed toy that resembles a very happy synth."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "plushie_synth"

/obj/item/toy/plush/mal0
	name = "Mal0 plushie"
	desc = "An adorable stuffed toy that resembles something you download on your pda."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "plushie_mal0"

/obj/item/toy/plush/nobl
	name = "classic fluffy skog plushie"
	desc = "It seems to be a small canine, not necessarily latex like you would suspect for some reason, but extremely squishy. This one is a limited edition old discontinued plushie model."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "nobl"
	squeak_override = list('modular_zubbers/sound/misc/dog_toy.ogg' = 1)

/obj/item/toy/plush/chirp_plush
	name = "chirping synth Plushie"
	desc = "It's warm to the touch."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "chirp"//Sprited by Kan3/kaylexi
	attack_verb_continuous = list("chirps", "chimes")
	attack_verb_simple = list("chirps")
	squeak_override = list('sound/machines/beep/beep.ogg' = 1)
	gender = FEMALE

/obj/item/toy/plush/bigdeer
	name = "big deer plushie"
	desc = "An incredibly round deer plush. It appears to have had too many berries for snack time."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "bigdeer" //sprited by Gavla
	attack_verb_simple = list("puff", "smother")
	squeak_override = list('modular_zubbers/sound/misc/squeakle.ogg' = 1)
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	inhand_icon_state = "bigdeer"

/obj/item/toy/plush/bubbledragon
	name = "bubbledragon plushie"
	desc = "This plush of a regal dragon seems to clean every surface it touches. When hugged, it squeaks and blows bubbles! An excellent companion for when TamaGoSlep"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "bubbledragon"
	squeak_override = list('modular_zubbers/sound/misc/squeakle.ogg' = 1)

/obj/item/toy/plush/bubbledragon/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cleaner, 3 SECONDS, pre_clean_callback=CALLBACK(src, PROC_REF(should_clean)))

/obj/item/toy/plush/bubbledragon/proc/should_clean(datum/cleaning_source, atom/atom_to_clean, mob/living/cleaner)
	return (src in cleaner)

/obj/item/toy/plush/headcrab
	name = "headcrab plushie"
	desc = "A small, parasitic alien from the borderworld of Xen, this one is fake."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "headcrab"

/obj/item/toy/plush/bellybird
	name = "bellybird plushie"
	desc = "It has a tag on the back. 'You seen the opera, now get ready for the theatrical release with the new Bellybird plushie. House Feather's patented design allows this plushie to feel almost lifelike with its synthetic feathers and smoothed scales, glow in the dark eyes and a round tummy to rest your head on, not to mention it comes complete with Autumn the snake tail! Witness Autumn in action as this flexible tail is able to snap her jaws and hiss at any opponent with such realism. Order now for only two low payments of 19.95!'"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "bellybird"
	squeak_override = list('modular_skyrat/modules/emotes/sound/emotes/hiss.ogg' = 1)

/obj/item/toy/plush/tiredtesh
	name = "tired tesh plushie"
	desc = "He looks very eepy. A tag on the back of the plushie reads, 'Happy birthday, big guy.'"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "tiredtesh"
	squeak_override = list('modular_zubbers/sound/emotes/nose_boop.ogg' = 1)

/obj/item/toy/plush/xenoplush
	name = "xenomorph plushie"
	desc = "A cute rendition of the notorious xenomorph. Its stuffing is an acidic green colour."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "xenoplush"
	squeak_override = list('sound/mobs/non-humanoids/hiss/hiss6.ogg' = 1)
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	inhand_icon_state = "xenoplush"
	attack_verb_continuous = list("hisses at", "bites", "chews", "chomps", "tail stabs")
	attack_verb_simple = list("hiss at", "bite", "chew", "chomp", "tail stab")

/obj/item/toy/plush/xenoplush/xenomaidplush
	name = "xenomorph maid plushie"
	desc = "A cute rendition of the notorious xenomorph, but in a maid costume. It's eager to help you clean the station."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "xenomaidplush"
	attack_verb_continuous = list("polishes", "cleans", "tidies", "washes")
	attack_verb_simple = list("polish", "clean", "tidy", "wash")

/obj/item/toy/plush/skyrat/jecca
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'

/obj/item/toy/plush/largeredslime
	name = "large red slime plushie" //Donator item exclusive for Blovy. Sprited by Casey/Keila.
	desc = "The plushie is squishy to touch and smells strongly of strawberry."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "blovyplushie"
	attack_verb_continuous = list("blorbles", "slimes", "absorbs")
	attack_verb_simple = list("blorble", "slime", "absorb")
	squeak_override = list('sound/effects/blob/blobattack.ogg' = 1)

/obj/item/toy/plush/tunafish
	name = "Piscene Paddle" //Donator plush for Astroturf, sprited by Crumpaloo
	desc = "Useful for more than just sashimi."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "tunafish"
	attack_verb_continuous = list("slaps", "whacks")
	attack_verb_simple = list("slap", "whack")
	squeak_override = list('sound/items/weapons/slap.ogg' = 1)
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	inhand_icon_state = "tunafish"

/obj/item/toy/plush/secoff
	name = "GalFed Secoff"
	desc = "A soft toy representing a popular, young officer, representing the alliance between GalFed and NT. The bottom of his work boot says 'Andy'"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "secoff"
	attack_verb_continuous = list("shoots (and misses)", "batongs", "annoys", "harmbatons", "magdumps")
	attack_verb_simple = list("shot (and missed)", "batong", "annoy", "harmbaton", "magdump")
	squeak_override = list('sound/items/weapons/gun/general/bolt_rack.ogg' = 1)

/obj/item/toy/plush/cescrewsplush
	name = "Chief Screws Plush" //Plush for Steals The Screwdriver/SteamStucKobold, sprited by stickygoat. and Amorbis
	desc = "An adorable blue Lizard plushie wearing a Chief Engineer's Uniform, Rocket Boots, and Meson Goggles. It has a strange, silicone pocket on its underside..."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "cescrewsplush"
	attack_verb_continuous = list("slaps", "plaps", "smears")
	attack_verb_simple = list("slap", "plap", "smear")
	gender = FEMALE
	squeak_override = list('sound/misc/soggy.ogg'=1)

/obj/item/toy/plush/cescrewsplush/examine(mob/user)
	. = ..()
	. += span_notice("Alt-click to take a look under her skirt.")

/obj/item/toy/plush/cescrewsplush/click_alt(mob/user)
	user.visible_message(span_notice("[user] turns [src], revealing the hole underneath."), span_notice("You turn [src], revealing a tight, lubed hole."))
	playsound(user, 'sound/effects/blob/blobattack.ogg', 50, TRUE)
	var/obj/item/toy/plush/fleshlight/screws/toy = new(null)
	qdel(src)
	user.put_in_hands(toy)
	return TRUE

/obj/item/toy/plush/internshiba
	name = "Intern Shiba Plush" //Plush for Kazumi Hasegawa/sprited by Amorbis
	desc = "An adorable shiba inu plushie of a well-known intern mutt."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "internshiba"
	attack_verb_continuous = list("baps", "paws", "claws")
	attack_verb_simple = list("bap", "paw", "claw")
	gender = MALE
	squeak_override = list('sound/mobs/non-humanoids/dog/growl2.ogg' = 1)

/obj/item/toy/plush/bottomsynf
	name = "CentCom Synth Fox Plush"
	desc = "The plush of a synth fox who enjoys being high in the chain of command. Or so it seems. It's wearing its favourite CentCom formal coat."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "bottomsynf"
	attack_verb_continuous = list("emags", "hacks", "geckers")
	attack_verb_simple = list("beeps", "boops", "pings", "geckers")
	gender = MALE
	squeak_override = list('sound/machines/terminal_alert_short.ogg' = 1)

// Silly plush for kurzaen, sprited and coded by Waterpig
// Spontaneously combusts when touched by other plushies
/obj/item/toy/plush/cat_annoying
	name = "\improper Annoying Cat Plush"
	desc = "This plush reeks of Green apples, and HATES physical affection. You can feel it looking at you with a judgmental gaze.."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "annoyingcat"
	gender = MALE
	squeak_override = list(
		'modular_skyrat/modules/emotes/sound/voice/scream_m1.ogg' = 1,
		'modular_skyrat/modules/emotes/sound/voice/scream_m2.ogg' = 1,
	)

/obj/item/toy/plush/cat_annoying/attackby(obj/item/I, mob/living/user, params)
	if(istype(I, /obj/item/toy/plush))
		combust()
	return ..()

/obj/item/toy/plush/cat_annoying/pre_attack(atom/A, mob/living/user, params)
	if(istype(A, /obj/item/toy/plush))
		combust()
	return ..()

/obj/item/toy/plush/cat_annoying/proc/combust()
	src.fire_act(5000)
	src.visible_message(span_notice("The [src.name] spontaneously combusts from physical affection!"))
	addtimer(CALLBACK(src, PROC_REF(ash)), 2 SECONDS)

/obj/item/toy/plush/cat_annoying/proc/ash()
	new /obj/effect/decal/cleanable/ash(get_turf(src))
	src.visible_message(span_warning("The [src.name] turns to ash!"))
	qdel(src)

// Plush for Vanilla
/obj/item/toy/plush/suspicious_protogen
	name = "\improper Suspicious protogen plush"
	desc = "A suspicious pink looking protogen plushie commonly seen roaming the station almost everywhere, \
			perfect for cuddling when you feel upset at something."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "pinkproot"
	gender = FEMALE
	squeak_override = list('modular_skyrat/modules/emotes/sound/emotes/dwoop.ogg' = 1)
	var/lewd = FALSE

/obj/item/toy/plush/suspicious_protogen/Initialize(mapload)
	. = ..()
	update_plush_state()

/obj/item/toy/plush/suspicious_protogen/proc/update_plush_state()
	if(lewd)
		name = "\improper Extra suspicious protogen plush"
		icon_state = "pinkproot"
		hitsound = null
	else
		name = "\improper Suspicious protogen plush"
		icon_state = "pinkproot"
		hitsound = initial(hitsound)
	inhand_icon_state = null
	update_appearance()
	update_inhand_icon()

/obj/item/toy/plush/suspicious_protogen/examine(mob/user)
	. = ..()
	if(lewd)
		. += span_purple("The zipper in her crotch is opened, exposing the secret fleshlight inside the plushie.")

/obj/item/toy/plush/suspicious_protogen/update_desc()
	..()
	if(lewd)
		desc = "A very suspicious pink looking protogen plushie with a well lubed tight hole underneath, perfect for fun times and stress relieving."
	else
		desc = "A suspicious pink looking protogen plushie commonly seen roaming the station almost everywhere, perfect for cuddling when you feel upset at something."

/obj/item/toy/plush/suspicious_protogen/click_ctrl_shift(mob/user)
	lewd = !lewd
	if(lewd)
		user.visible_message(span_notice("[user] unzips [src]"), span_notice("You unzip [src], revealing a secret hole in the plushie."))
		playsound(user, 'sound/items/zip/zip.ogg', 50, TRUE)
	else
		user.visible_message(span_notice("[user] zips [src] back up."), span_notice("You zip [src]. Concealing her secret hole."))
		playsound(user, 'sound/items/zip/zip_up.ogg', 50, TRUE)
	update_plush_state()
	return TRUE

/obj/item/toy/plush/suspicious_protogen/attack(mob/living/carbon/human/target, mob/living/carbon/human/user)
	if(!lewd)
		return ..()
	var/obj/item/clothing/sextoy/fleshlight/proxy = new(loc)
	proxy.name = name
	proxy.desc = desc
	proxy.icon = icon
	proxy.icon_state = icon_state
	. = proxy.attack(target, user)
	playsound(user, 'modular_skyrat/modules/emotes/sound/emotes/dwoop.ogg', 50, TRUE)
	qdel(proxy)

// Plush for ZeferwasnttakenFR
/obj/item/toy/plush/foxy_plush
	name = "tiny prankster fox plush"
	desc = "A fox plush made to look like a certain prankster fox. Unsuprisingly it also smells like ocean breeze and a nice warm forge. \ Batteries not included for the plastic arm!"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "FoxyPlush"
	gender = MALE
	squeak_override = list('modular_zubbers/sound/emotes/claponce1.ogg' = 1)

// Rin/Yayyay007's plush
/obj/item/toy/plush/squeaky_toy
	name = "squeaky rat plushie"
	desc = "A plush made to order of a particular rodent. Smells like an awful lover. \ A small sticker says, TUG MY EARS!"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "squeaky_toy"
	gender = MALE
	squeak_override = list('sound/mobs/non-humanoids/mouse/mousesqueek.ogg' = 1)

// Sophie/Cydia's plush
/obj/item/toy/plush/androiddog
	name = "android dog plushie"
	desc = "A faded plushie toy of an android dog. Will not bite. \ A sticker says 'Push me!' on a little heart on the hand."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "androiddog"
	gender = FEMALE
	squeak_override = list('modular_zubbers/sound/emotes/arf.ogg' = 1)

// xPokee's plush
/obj/item/toy/plush/ghoul
	name = "intern ghoul plushie"
	desc = "Even the marketable plushie of this thing is utterly terrifying. At least it's cuddly..."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "johnghoul"
	attack_verb_continuous = list("ghouls")
	attack_verb_simple = list("ghoul")

// plushie for BeoTheKobold
// sprite by Cepha, code by Mitryll
/obj/item/toy/plush/mold_kobold
	name = "hemophage awareness kobold"
	desc = "A cuddly kobold plushie. Produced by Nanotrasen in the soft likeness of a hemophage employee; \
			focus groups thought this design played less into hemophage stereotypes as opposed to the previous iteration, \
			Lord Grog the Vile Parasite. A tag on the left leg says 10% of proceeds go to blood banks!"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "themold"
	attack_verb_continuous = list("bites", "curses", "drains")
	attack_verb_simple = list("bite", "invoke", "claw")
	gender = FEMALE

// Plushie for Decinomics
/obj/item/toy/plush/sinvox
	name = "sinister vox plushie"
	desc = "An evil looking toy. It's got a vox beak that splits into mandibles like a bug;\
		its tail looks like a copy of the xenomorph plushie stitched together poorly.\
		Property and copyright of VOXXXED Studios..."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "sinvox"
	attack_verb_continuous = list("hisses at", "bites", "mauls", "quills", "tail stabs")
	attack_verb_simple = list("hiss at", "bite", "maul", "quill", "tail stab")
	gender = MALE
	squeak_override = list(
		'sound/mobs/non-humanoids/hiss/hiss2.ogg' = 1,
		'modular_skyrat/modules/emotes/sound/emotes/voxrustle.ogg' = 1,
	)

/obj/item/toy/plush/mothroach_plush
	name = "mothroach plush"
	desc = "A plushie featuring the likeness everyone's favorite genetic freak-turned station pet. Do not soak it in milk and throw it against a wall."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "mothroach"
	attack_verb_continuous = list("mothroaches", "moths", "roaches")
	attack_verb_simple = list("mothroach", "moth", "roach")
	gender = MALE
	squeak_override = list( 'sound/mobs/humanoids/moth/scream_moth.ogg' = 1, )

/obj/item/toy/plush/moth/lovers
	name = "lovers moth plushie"
	desc = "An adorable mothperson plushie. It's a lovely bug!"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "moffplush_lovers"

/obj/item/toy/plush/lazy_synth
	name = "lazy synth plush"
	desc = "A soft plush of an extremely lazy synth. Might be found loafing in random places."
	attack_verb_continuous = list("squishes", "loafs on", "sleeps on", "eggs")
	attack_verb_simple = list("squish", "loaf on", "sleep on", "egg")
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "lazy_synth"
	squeak_override = list('modular_zubbers/sound/misc/squeakle.ogg' = 1)

/obj/item/toy/plush/goatplushie
	name = "strange goat plushie"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "goat"
	desc = "Despite its cuddly appearance and plush nature, it will beat you up all the same. Goats never change."
	squeak_override = list('sound/items/weapons/punch1.ogg'=1)
	/// Whether or not this goat is currently taking in a monsterous doink
	var/going_hard = FALSE
	/// Whether or not this goat has been flattened like a funny pancake
	var/splat = FALSE

/obj/item/toy/plush/goatplushie/Initialize(mapload)
	. = ..()
	var/static/list/loc_connections = list(
		COMSIG_TURF_INDUSTRIAL_LIFT_ENTER = PROC_REF(splat),
	)
	AddElement(/datum/element/connect_loc, loc_connections)

/obj/item/toy/plush/goatplushie/attackby(obj/item/cigarette/rollie/fat_dart, mob/user, list/modifiers, list/attack_modifiers)
	if(!istype(fat_dart))
		return ..()
	if(splat)
		to_chat(user, span_notice("[src] doesn't seem to be able to go hard right now."))
		return
	if(going_hard)
		to_chat(user, span_notice("[src] is already going too hard!"))
		return
	if(!fat_dart.lit)
		to_chat(user, span_notice("You'll have to light that first!"))
		return
	to_chat(user, span_notice("You put [fat_dart] into [src]'s mouth."))
	qdel(fat_dart)
	going_hard = TRUE
	update_icon(UPDATE_OVERLAYS)

/obj/item/toy/plush/goatplushie/proc/splat(datum/source)
	SIGNAL_HANDLER
	if(splat)
		return
	if(going_hard)
		going_hard = FALSE
		update_icon(UPDATE_OVERLAYS)
	icon_state = "goat_splat"
	playsound(src, SFX_DESECRATION, 50, TRUE)
	visible_message(span_danger("[src] gets absolutely flattened!"))
	splat = TRUE

/obj/item/toy/plush/goatplushie/examine()
	. = ..()
	if(splat)
		. += span_notice("[src] might need medical attention.")
	if(going_hard)
		. += span_notice("[src] is going so hard, feel free to take a picture.")

/obj/item/toy/plush/goatplushie/update_overlays()
	. = ..()
	if(going_hard)
		. += "goat_dart"

/obj/item/toy/plush/sunny_plush
	name = "weighty moostoat plushie"
	desc = "A soft, weighted plushie of a moostoat. Very comfortable to hug and have lying on you. It smells of fresh milk."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "sunny_plush"
	squeak_override = list(
		'modular_skyrat/modules/emotes/sound/voice/moo.ogg' = 1,
		'sound/mobs/non-humanoids/stoat/stoat_sounds.ogg' = 1,
	)

//Plushie for and by Lazhannya
//Original Design by Cepha
/obj/item/toy/plush/amber_shadekin_plush
	name = "Squishy Shadekin Plush"
	desc = "A plushie featuring the likeness of a certain self declared mad genius shadekin. It smells faintly of cinnamon."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "amberalert"
	attack_verb_continuous = list("mars at", "bites", "chomps", "paws at", "fwoomps", "marmars")
	attack_verb_simple = list("mar", "bite", "chomp", "paw", "fwoomp", "marmar")
	gender = FEMALE
	squeak_override = list('modular_zubbers/sound/emotes/sound_voice_mar.ogg' = 1)

//Marketable Plushie of Vega VI, made by Ssalty
/obj/item/toy/plush/ethereal
	name = "businessman ethereal plush"
	desc = "A plushie showing a succesful ethereal, manufactured in attempts to raise visibility of Sproutians and their culture, and 3% are going to charity! Its shoe-straps can be tugged on to activate the voicebox, playing real ethereal noises!"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "ethereal"
	attack_verb_continuous = list("businesscard-slaps", "financially educates", "threatens to sue", "zaps", "bzzts", "buzzes")
	attack_verb_simple = list("businesscard-slap", "financially educate", "threaten to sue", "zap", "bzzt", "buzz")
	squeak_override = list('sound/effects/sparks/sparks1.ogg' = 98, 'sound/mobs/non-humanoids/hygienebot/cutarteries.ogg' = 1, 'sound/items/dump_it.ogg' = 1)

//Plushie for Roxy, of Cellophane
/obj/item/toy/plush/cello_plush
	var/shirt = TRUE
	name = "concerningly large merseed plush"
	desc = "A large, silky-soft plushie of a merseed dragon. When you hug it, you can't get your arms around it no matter how hard you try."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	icon_state = "celloplush"
	inhand_icon_state = "celloplush-shirt"
	attack_verb_continuous = list("squishes", "smothers", "smacks", "bullies", "pancakes", "flops at", "smears", "dents")
	attack_verb_simple = list("squish", "smother", "smack", "bully", "pancake", "flop", "smear", "dent")
	gender = FEMALE
	squeak_override = list(
		'sound/mobs/non-humanoids/fish/fish_slap1.ogg' = 1, 'sound/mobs/non-humanoids/fish/fish_slap2.ogg' = 1,
		)

/obj/item/toy/plush/cello_plush/click_alt(mob/user)
	shirt = !shirt
	if(!shirt)
		balloon_alert(user, "tummy shown...")
		icon_state = "celloplush-alt"
		inhand_icon_state = "celloplush-alt"

	else
		balloon_alert(user, "tummy tucked away...")
		icon_state = "celloplush"
		inhand_icon_state = "celloplush-shirt"

	update_inhand_icon()
	return ..()

//Plushie for / of MyrThel
/obj/item/toy/plush/myrthel_plush
	var/myrfire = TRUE
	light_system = COMPLEX_LIGHT
	light_range = 2
	light_power = 1.4
	light_color = COLOR_LIGHT_ORANGE
	light_on = FALSE
	name = "extra hot moth plush"
	desc = "An action plush of a mothic engineer. Comes with family-friendly, self-igniting action! Not a viable source of heat, or fire. "
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	icon_state = "myrthel-plush"
	inhand_icon_state = "myrthelplush"
	attack_verb_continuous = list("smacks", "beans", "paffs", "buzzes", "dents")
	attack_verb_simple = list("smack", "bean", "paff", "buzz", "dent")
	gender = MALE
	squeak_override = list(
		'sound/mobs/humanoids/moth/moth_death.ogg' = 3,
		'sound/mobs/humanoids/moth/moth_chitter.ogg' = 3,
		'sound/mobs/humanoids/moth/moth_flutter.ogg' = 3,
		'sound/mobs/humanoids/moth/moth_squeak.ogg' = 3,
		'sound/items/weapons/emitter.ogg' = 1,
		'sound/items/weapons/emitter2.ogg' = 1,
		'sound/effects/sparks/sparks4.ogg' = 1,
		)

/obj/item/toy/plush/myrthel_plush/click_alt(mob/user)
	myrfire = !myrfire
	if(!myrfire)
		set_light_on(TRUE)
		playsound(src, 'sound/effects/fire_puff.ogg', 20, TRUE)
		playsound(src, 'sound/mobs/humanoids/moth/scream_moth.ogg', 20, TRUE)
		icon_state = "myrthel-plush-fire"
	else
		set_light_on(FALSE)
		playsound(src, 'sound/effects/wounds/sizzle2.ogg', 10, TRUE)
		icon_state = "myrthel-plush"
	update_light()
	return ..()

//Plushie for thebonezone66 by EmiAne of "Hyutopi Accrea"
/obj/item/toy/plush/hyutopi_plush
	name = "moonshine moth plush"
	desc = "A burnt-smelling stuffed plush bearing the resemblance of a Berry Donk Pocket devouring, perpetually exhausted, twitchy Mothman.\
	The plushie, much like the real deal, will also likely struggle to actually love you back when you give it affection."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	icon_state = "hyutopi-plush"
	inhand_icon_state = "hyuplush"
	slot_flags = ITEM_SLOT_BELT
	worn_icon = 'modular_zubbers/icons/mob/clothing/belts/belts.dmi'
	worn_icon_state = "hyuplushworn"
	attack_verb_continuous = list("tackles", "tickles", "bolas", "handcuffs", "spears", "missiles", "twitches", "slaps", "kisses", "hugs", "wheezes")
	attack_verb_simple = list("tackle", "tickle", "bola", "handcuff", "spear", "missile", "twitch", "slap", "kiss", "hug", "wheeze")
	gender = MALE
	squeak_override = list(
		'sound/mobs/humanoids/moth/moth_chitter.ogg' = 3,
		'sound/mobs/humanoids/moth/moth_flutter.ogg' = 3,
		'sound/mobs/humanoids/moth/moth_squeak.ogg' = 3,
		'sound/mobs/humanoids/moth/scream_moth.ogg' = 2,
		'sound/effects/spray.ogg' = 2,
		'sound/items/weapons/egloves.ogg' = 1,
		)

////Plushie by and for EmiAne, "Astra"
/obj/item/toy/plush/astra_plush
	name = "stardust moth plush"
	desc = "A plush bearing the resemblance of a certain Mothwoman, always open to lend an antenna for when you need someone to listen.\
	It appears to be covered in a glitter like substance that rubs off and gets everywhere."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	icon_state = "astra-plush"
	inhand_icon_state = "astraplush"
	slot_flags = ITEM_SLOT_BELT
	worn_icon = 'modular_zubbers/icons/mob/clothing/belts/belts.dmi'
	worn_icon_state = "astraplushworn"
	attack_verb_continuous = list("dazzles", "photographs", "baps", "hugs", "swats", "smacks", "judges")
	attack_verb_simple = list("dazzle", "photograph", "bap", "hug", "swat", "smack", "judge")
	gender = FEMALE
	squeak_override = list(
		'sound/mobs/humanoids/moth/moth_chitter.ogg' = 3,
		'sound/mobs/humanoids/moth/moth_flutter.ogg' = 3,
		'sound/mobs/humanoids/moth/moth_squeak.ogg' = 3,
		'sound/mobs/humanoids/moth/scream_moth.ogg' = 2,
		'sound/items/handling/drinkglass_drop.ogg' = 2,
		'sound/items/polaroid/polaroid2.ogg' = 1,
		SFX_LIQUID_POUR = 1,
		SFX_DEFAULT_LIQUID_SLOSH = 1,
		)


// Plushie coded and sprited by Mathilde.
// Props to Seijan-Etroix for helping with the design!
/obj/item/toy/plush/tian_plush
	name = "bureaucratic goat plush"
	desc = "A giant, weighted plushie of a goat-carp bureaucrat, who seems to be very hungry for paper(work). It's nearly impossible to get your arms all the way around her.<br><br><span style=color:#6685F5><i>A tag on the back reads 'Comfort provided under official licence.'</i></span>"
	attack_verb_continuous = list("stomps", "smothers", "buries", "squishes", "nibbles", "gnashes", "flattens", "pummels", "chomps")
	attack_verb_simple = list("stomp", "smother", "bury", "squish", "nibble", "gnash", "flatten", "pummel", "chomp")
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "tianplush"
	gender = FEMALE
	squeak_override = list('modular_zubbers/sound/misc/meatybaa.ogg'=1)
	var/shirt = TRUE

	var/bg_color = "#9b2e8c"
	var/static/list/folder_insertables = typecacheof(list(
		/obj/item/paper,
		/obj/item/photo,
		/obj/item/documents,
		/obj/item/paperwork,
	))

/obj/item/toy/plush/tian_plush/interact(mob/user)
	return

/obj/item/toy/plush/tian_plush/attack_self_secondary(mob/user, modifiers)
	. = ..()
	if(.)
		return
	add_fingerprint(user)
	ui_interact(user)
	return TRUE

/obj/item/toy/plush/tian_plush/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	if(. == SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN)
		return
	add_fingerprint(user)
	ui_interact(user)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

//Plot armour
/obj/item/toy/plush/tian_plush/attackby(obj/item/I, mob/living/user, list/modifiers, list/attack_modifiers)
	if(I.get_sharpness())
		to_chat(user, span_notice("[I] just bounces off!"))
		return
	return ..()

//The plushie works exactly like a folder
/obj/item/toy/plush/tian_plush/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(is_type_in_typecache(tool, folder_insertables))
		if(!user.transferItemToLoc(tool, src, silent = FALSE))
			return ITEM_INTERACT_BLOCKING
		balloon_alert(user, "nom!")
		return ITEM_INTERACT_SUCCESS
	return NONE

/obj/item/toy/plush/tian_plush/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(!is_type_in_typecache(interacting_with, folder_insertables))
		return NONE
	var/obj/item/item_to_insert = interacting_with
	if(item_to_insert.loc == user)
		if(!user.transferItemToLoc(item_to_insert, src, silent = TRUE))
			return ITEM_INTERACT_BLOCKING
	else
		item_to_insert.do_pickup_animation(src)
		item_to_insert.forceMove(src)
	playsound(src, item_to_insert.pickup_sound, PICKUP_SOUND_VOLUME, item_to_insert.sound_vary, ignore_walls = FALSE)
	balloon_alert(user, "nom!")
	return ITEM_INTERACT_SUCCESS

/obj/item/toy/plush/tian_plush/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "Folder")
		ui.open()

/obj/item/toy/plush/tian_plush/ui_data(mob/user)
	var/list/data = list()
	data["bg_color"] = "[bg_color]"
	data["folder_name"] = "[name]"

	data["contents"] = list()
	data["contents_ref"] = list()
	for(var/Content in src)
		data["contents"] += "[Content]"
		data["contents_ref"] += "[REF(Content)]"

	return data

/obj/item/toy/plush/tian_plush/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return

	if(!IS_UNCONSCIOUS_OR_CRIT(usr) || HAS_TRAIT(usr, TRAIT_HANDS_BLOCKED))
		return

	switch(action)
		if("remove")
			var/obj/item/Item = locate(params["ref"]) in src
			if(istype(Item))
				Item.forceMove(usr.loc)
				usr.put_in_hands(Item)
				to_chat(usr, span_notice("You remove [Item] from [src]."))
				. = TRUE
		if("examine")
			var/obj/item/Item = locate(params["ref"]) in src
			if(istype(Item))
				usr.examinate(Item)
				. = TRUE
//Belly
/obj/item/toy/plush/tian_plush/click_alt(mob/user)
	shirt = !shirt
	if(!shirt)
		balloon_alert(user, "tummy shown...")
		icon_state = "tianplush-alt"

	else
		balloon_alert(user, "tummy tucked away...")
		icon_state = "tianplush"
	return ..()

// Plushling, used when plushnium reactions fail
/obj/item/toy/plush/plushling
	name = "peculiar plushie"
	desc = "An adorable stuffed toy- wait, did it just move?"
	/// Cooldown ticks between absorbs
	var/absorb_cooldown = 100
	/// When can it absorb another plushie
	var/next_absorb = 0
	var/check_interval = 20
	var/next_check = 0

/obj/item/toy/plush/plushling/attack_self(mob/user)
	if(!user)
		return
	to_chat(user, span_warning("You try to pet the plushie, but recoil as it bites your hand instead! OW!"))
	var/mob/living/carbon/human/human_user = user
	if(!human_user)
		return
	human_user.add_mood_event("plush_bite", /datum/mood_event/plush_bite)
	human_user.apply_damage(5, BRUTE, pick(BODY_ZONE_L_ARM, BODY_ZONE_R_ARM))
	addtimer(CALLBACK(human_user, TYPE_PROC_REF(/mob/living/carbon/human, dropItemToGround), src, TRUE), 1)

/obj/item/toy/plush/plushling/New()
	var/initial_state = pick("mothroach", "moffplush_lovers", "johnghoul")
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = initial_state
	START_PROCESSING(SSobj, src)
	return ..()

/obj/item/toy/plush/plushling/Destroy()
	STOP_PROCESSING(SSobj, src)
	return ..()

/obj/item/toy/plush/plushling/process()
	if(world.time < next_absorb || world.time < next_check)
		return
	next_check = world.time + check_interval
	var/obj/item/toy/plush/target
	for(var/obj/item/toy/plush/possible_target in loc) //First, it tries to get anything in its same location, be it a tile or a backpack
		if(possible_target == src || istype(possible_target, /obj/item/toy/plush/plushling))
			continue
		target = possible_target
		break
	if(!target)
		if(!isturf(loc))
			return
		for(var/obj/item/toy/plush/adjacent_plush in oview(1, src)) //If that doesn't work, it hunts for plushies adjacent to its own tile
			if(istype(adjacent_plush, /obj/item/toy/plush/plushling)) //These do not hunt their own kind
				continue
			src.throw_at(adjacent_plush, 1, 2)
			visible_message(span_danger("[src] leaps at [adjacent_plush]!"))
			break
		return
	if(istype(target, /obj/item/toy/plush/plushling)) //These do not consume their own.
		return
	next_absorb = world.time + absorb_cooldown
	plushie_absorb(target)

/obj/item/toy/plush/plushling/proc/plushie_absorb(obj/item/toy/plush/victim)
	if(!victim)
		return
	visible_message(span_warning("[src] gruesomely mutilates [victim], leaving nothing more than dust!"))
	name = victim.name
	desc = victim.desc + " Wait, did it just move..?"
	icon_state = victim.icon_state
	squeak_override = victim.squeak_override
	new /obj/effect/decal/cleanable/ash(get_turf(victim))
	qdel(victim)

/obj/item/toy/plush/plushling/love(obj/item/toy/plush/kisser, mob/living/user) //You shouldn't have come here, poor plush.
	if(!kisser)
		return
	plushie_absorb(kisser)

/obj/item/toy/plush/aeri
	name = "Interdimensional Terrorist Plushie"
	desc = "A highly controversial silicone 'plushie' modeled after its infamous namesake. Pulled from most storefronts after a spectacular public backlash, it now survives mainly through grey-market resellers. Rumor has it a few limited-run units shipped with a functional handheld railgun."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "aeri"
	inhand_icon_state = null
	attack_verb_continuous = list("cuddles", "squeaks", "hugs", "caresses")
	attack_verb_simple = list("cuddle", "squeak", "hug", "caress")
	squeak_override = list(
		'modular_zubbers/sound/lewd/rubber1.ogg' = 1,
		'modular_zubbers/sound/lewd/rubber2.ogg' = 1,
		'modular_zubbers/sound/lewd/rubber3.ogg' = 1
	)
	var/clothed = TRUE

/obj/item/toy/plush/aeri/Initialize(mapload)
	. = ..()
	update_plush_state()

/obj/item/toy/plush/aeri/proc/update_plush_state()
	if(clothed)
		name = "Interdimensional Terrorist Plushie"
		desc = "A highly controversial silicone 'plushie' modeled after its infamous namesake. Pulled from most storefronts after a spectacular public backlash, it now survives mainly through grey-market resellers. Rumor has it a few limited-run units shipped with a functional handheld railgun."
		icon_state = "aeri"
		//probably not necessary to put the verb and squeak override once again here but it kinda bugs out if I don't
		attack_verb_continuous = list("cuddles", "squeaks", "hugs", "caresses")
		attack_verb_simple = list("cuddle", "squeak", "hug", "caress")
		squeak_override = list(
			'modular_zubbers/sound/lewd/rubber1.ogg' = 1,
			'modular_zubbers/sound/lewd/rubber2.ogg' = 1,
			'modular_zubbers/sound/lewd/rubber3.ogg' = 1
		)
		hitsound = initial(hitsound)
	else
		name = "Interdimensional terrorist Doll"
		desc = "Without the outfit, the 'plushie' label becomes much harder to defend. Beneath the clothing is a glossy, stretchable silicone shell with ribbed orifices and breasts that experts have described as 'Fuckable'."
		icon_state = "aeri-alt"
		attack_verb_continuous = list("cuddles", "squeaks", "hugs", "caresses")
		attack_verb_simple = list("cuddle", "squeak", "hug", "caress")
		squeak_override = list(
			'modular_zubbers/sound/lewd/rubber1.ogg' = 1,
			'modular_zubbers/sound/lewd/rubber2.ogg' = 1,
			'modular_zubbers/sound/lewd/rubber3.ogg' = 1
		)
		hitsound = null
	inhand_icon_state = null
	update_appearance()
	update_inhand_icon()

/obj/item/toy/plush/aeri/update_desc()
	..()
	if(clothed)
		desc = "A highly controversial silicone 'plushie' modeled after its infamous namesake. Pulled from most storefronts after a spectacular public backlash, it now survives mainly through grey-market resellers. Rumor has it a few limited-run units shipped with a functional handheld railgun."
	else
		desc = "Without the outfit, the 'plushie' label becomes much harder to defend. Beneath the clothing is a glossy, stretchable silicone shell with ribbed orifices and breasts that experts have described as 'Fuckable'."

/obj/item/toy/plush/aeri/examine(mob/user)
	. = ..()
	if(clothed)
		. += span_purple("Alt-click to remove the plushie's clothes.")
	else
		. += span_purple("Alt-click to dress the doll back up.")

/obj/item/toy/plush/aeri/click_alt(mob/user)
	clothed = !clothed
	if(clothed)
		to_chat(user, span_notice("You dress [src] back up."))
	else
		to_chat(user, span_notice("You remove [src]'s clothes."))
	playsound(user, 'modular_zubbers/sound/lewd/rubber1.ogg', 50, TRUE)
	update_plush_state()
	return TRUE

/obj/item/toy/plush/aeri/attack(mob/living/carbon/human/target, mob/living/carbon/human/user)
	if(clothed)
		return ..()
	var/obj/item/toy/plush/fleshlight/proxy = new(loc)
	proxy.name = name
	proxy.desc = desc
	proxy.icon = icon
	proxy.icon_state = icon_state
	. = proxy.attack(target, user)
	qdel(proxy)

//If you suicide with this toy it just summons a BSA smite on you
/obj/item/toy/plush/aeri/suicide_act(mob/living/carbon/human/user)
	user.visible_message(span_suicide("[user] angers the plushie! Oh god, it's locking a Bluespace Artillery strike onto [user.p_them()]! It looks like [user.p_theyre()] trying to kill [user.p_them()]self!"))
	var/datum/smite/bsa/bluespace_smite = new()
	bluespace_smite.effect(user.client, user)
	return BRUTELOSS

//Sprite from SS14 Main. Sprited by Orsoniks (rivey0 on discord)
/obj/item/toy/plush/expie
	name = "Experiment Plushie"
	icon_state = "expie"
	slot_flags = ITEM_SLOT_HEAD
	worn_icon = 'modular_zubbers/icons/mob/clothing/head/hats.dmi'
	worn_icon_state = "expie"
	desc = "A plushie of a canid of sorts. It yearns to be detonated on a landmine."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	attack_verb_simple = list("bark", "growl", "whine")
	squeak_override = list('modular_zubbers/sound/misc/plushie.ogg' = 1)
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	inhand_icon_state = "expie"

/obj/item/toy/plush/expie/worn_overlays(mutable_appearance/standing, isinhands, icon_file) //emissive glow when worn on head.
	. = ..()
	if(!isinhands)
		. += emissive_appearance(icon_file, "[icon_state]-emissive", src, alpha = src.alpha, effect_type = EMISSIVE_BLOOM)

/obj/item/toy/plush/expie/item_interaction(mob/living/feeder, obj/item/reagent_containers/applicator/pill/enom, list/modifiers)
	if(!istype(enom))
		return ..()
	enom.forceMove(src) // pill go into the expie stummy
	to_chat(feeder, span_notice("You feed the [enom] to [src] and watch as it eats..."))
	playsound(src, 'modular_zubbers/sound/misc/eatcrunch.ogg', 75, TRUE)
	addtimer(CALLBACK(src, PROC_REF(eat), feeder, enom), 3 SECONDS)
	return ITEM_INTERACT_SUCCESS

/obj/item/toy/plush/expie/proc/eat(mob/living/feeder, obj/item/reagent_containers/applicator/pill/enom)
	if(istype(enom, /obj/item/reagent_containers/applicator/pill))
		SpinAnimation(speed = 0.3 SECONDS, loops = 3)
	qdel(enom)
	return

//expie reacts to being splashed
/obj/item/toy/plush/expie/proc/splash_reagents()
	SIGNAL_HANDLER
	playsound(src, 'modular_zubbers/sound/misc/dogshake.ogg', 75)
	spasm_animation(2 SECONDS)
	visible_message(span_warning("[src] gets soaked and shakes itself off!"))

/obj/item/toy/plush/expie/Initialize(mapload)
	. = ..()
	RegisterSignal(src, COMSIG_ATOM_SPLASHED, PROC_REF(splash_reagents))

/datum/reagent/consumable/milk/expose_obj(obj/exposed_obj, reac_volume, methods=TOUCH, show_message=TRUE) //spill milk on the expie to make it milky
	. = ..()
	if(!istype(exposed_obj, /obj/item/toy/plush/expie))
		return

	var/obj/item/toy/plush/expie/milked = exposed_obj
	milked.name = /obj/item/toy/plush/expie/milky::name
	milked.desc = /obj/item/toy/plush/expie/milky::desc
	milked.worn_icon_state = /obj/item/toy/plush/expie/milky::worn_icon_state
	milked.icon_state = /obj/item/toy/plush/expie/milky::icon_state
	milked.inhand_icon_state = /obj/item/toy/plush/expie/milky::inhand_icon_state

/obj/item/toy/plush/expie/milky
	name = "Milky Plushie"
	desc = "A plushie of snowy-white, furred canid. Maybe it'll trade something with you?"
	worn_icon_state = "milky"
	icon_state = "milky"
	inhand_icon_state = "milky"

/obj/item/toy/plush/fox_protogen
	name = "\improper Silly Protogen plushie"
	desc = "A silly looking fox protogen made to be extremly squishable with folding tails, the inside being fluffier then the outside, seems to pair wonderfully with the Suspicious Protogen Plushie."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "foxproot"
	gender = FEMALE
	squeak_override = list('modular_zubbers/code/modules/emotes/sound/voice/foxgecker.ogg' = 1)

//Plush for Slicerv
/obj/item/toy/plush/tangerine
	name = "\improper Citrus teshari plushie"
	desc = "A traffic cone, no wait... It's a cute fluffy orange teshari with a cloak, it smells like tangerines."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "tangie" //sprited by BitSynergy
	attack_verb_simple = list("fluff", "chirp", "peck")
	squeak_override = list('modular_skyrat/modules/emotes/sound/voice/peep_once.ogg' = 1)
	gender = MALE

/obj/item/toy/plush/tangerine/interact(mob/user)
	playsound(user, 'modular_skyrat/modules/emotes/sound/voice/trills.ogg', 50, TRUE)

// Updated plush for Noble
/obj/item/toy/plush/noble	// Updated version of item/toy/plush/nobl
	name = "\improper Medical skulldog plushie"
	desc = "A small and fluffy skulldog plushie wearing a tiny paramedic coat, he's extremely squishy."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "nobl2"
	squeak_override = list('modular_zubbers/sound/misc/dog_toy.ogg' = 1)
	var/clothed = TRUE

/obj/item/toy/plush/noble/Initialize(mapload)
	. = ..()
	update_plush_state()

/obj/item/toy/plush/noble/proc/update_plush_state()
	if(clothed)
		name = "\improper Medical skulldog plushie"
		icon_state = "nobl2" //sprited by BitSynergy
		squeak_override = list('modular_zubbers/sound/misc/dog_toy.ogg' = 1)
		hitsound = initial(hitsound)
	else
		name = "\improper Fluffy skulldog plushie"
		icon_state = "nobl2-alt"
		squeak_override = list('modular_zubbers/sound/misc/dog_toy.ogg' = 1)
		hitsound = null
	inhand_icon_state = null
	update_appearance()
	update_inhand_icon()

/obj/item/toy/plush/noble/examine(mob/user)
	. = ..()
	if(clothed)
		. += span_purple("Alt-click to undress this plushie.")
	else
		. += span_purple("Alt-click to dress this plushie back up.")

/obj/item/toy/plush/noble/update_desc() // update_plush_state() doesn't update the description properly but this worked for me
	..()
	if(clothed)
		desc = "A small and fluffy skulldog plushie wearing a tiny paramedic coat, he's extremely squishy."
	else
		desc = "A small and fluffy... Good grief he's naked! A naked and squishy skulldog plushie, you notice it has been modified with a conveniently placed hole underneath."

/obj/item/toy/plush/noble/click_alt(mob/user)
	clothed = !clothed
	if(clothed)
		user.visible_message(span_notice("[user] dresses the [src] back up."), span_notice("You dress the [src] back up."))
		playsound(user, 'sound/items/zip/zip_up.ogg', 50, TRUE)
	else
		user.visible_message(span_notice("[user] undresses the [src], how scandalous!"), span_notice("You undress the [src]. You notice a tight hole under the plushie..."))
		playsound(user, 'sound/items/zip/zip.ogg', 50, TRUE)
	update_plush_state()
	return TRUE

/obj/item/toy/plush/noble/attack(mob/living/carbon/human/target, mob/living/carbon/human/user)
	if(clothed)
		return ..()
	var/obj/item/clothing/sextoy/fleshlight/proxy = new(loc)
	proxy.name = name
	proxy.desc = desc
	proxy.icon = icon
	proxy.icon_state = icon_state
	. = proxy.attack(target, user)
	playsound(user, 'modular_zubbers/sound/misc/dog_toy.ogg', 50, TRUE)
	qdel(proxy)

// Plush for Bit_Synergy
/obj/item/toy/plush/blue_synth
	name = "\improper Blue synth plushie"
	desc = "A grumpy looking experimental synth plushie, his unamused gaze stares blankly into the distance, it has a beautiful fluffy glowing fiber optic mane. \
	It has been roughly repaired with duct tape and his visor seems to glitch every now and then but he's cuddly as always."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "bluesynth" //sprited by BitSynergy
	attack_verb_continuous = list("beeps")
	attack_verb_simple = list("beep")
	squeak_override = list('modular_skyrat/modules/emotes/sound/emotes/twobeep.ogg' = 1)
	gender = MALE

/obj/item/toy/plush/blue_synth/examine(mob/user)
	. = ..()
	. += span_warning("Warning label: DO NOT MICROWAVE")

/obj/item/toy/plush/blue_synth/microwave_act(obj/machinery/microwave/microwave_source, mob/microwaver, randomize_pixel_offset)
	..()
	microwave_source.spark()
	explosion(src, heavy_impact_range = 1, light_impact_range = 2)

/obj/item/toy/plush/protective_protogen
	name = "\improper Protective protogen plushie"
	desc = "A protective pink looking protogen plushie with quite the generous and defensive mindset, \
		a critter that will most likely always be around to make one feel better and cheer them up. \
		This is the emotional support you need when the real thing isn't around, perfect for spilling your thoughts and worries into, it's unbearably soft..."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "dominic_new"
	gender = MALE
	squeak_override = list('modular_skyrat/modules/emotes/sound/emotes/dwoop.ogg' = 1)
	var/obj/item/inserted_item = null
	var/static/list/contained_item = list(
		/obj/item/clothing/sextoy/dildo,
	)

/obj/item/toy/plush/protective_protogen/Initialize(mapload)
	. = ..()
	if(inserted_item)
		inserted_item = new inserted_item(src)

/obj/item/toy/plush/protective_protogen/Destroy()
	if(istype(inserted_item))
		QDEL_NULL(inserted_item)
	return ..()

/obj/item/toy/plush/protective_protogen/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	. = ..()
	if(.)
		return .
	if(!is_type_in_list(tool, contained_item))
		return NONE
	if(!user.transferItemToLoc(tool, src))
		return ITEM_INTERACT_BLOCKING
	else
		balloon_alert(user, "attached [tool]")
		inserted_item = tool
		playsound(src, 'modular_zubbers/sound/lewd/rubber3.ogg', 50, TRUE)
		update_plush_state()
	return ITEM_INTERACT_SUCCESS

/obj/item/toy/plush/protective_protogen/proc/remove_item(mob/user)
	if(inserted_item)
		balloon_alert(user, "removed [inserted_item]")
		user.put_in_hands(inserted_item)
		inserted_item = null
		playsound(src, 'modular_zubbers/sound/lewd/rubber2.ogg', 50, TRUE)
		update_plush_state()

/obj/item/toy/plush/protective_protogen/click_alt(mob/user)
	remove_item(user)
	return CLICK_ACTION_SUCCESS

/obj/item/toy/plush/protective_protogen/proc/update_plush_state()
	if(!inserted_item)
		name = "\improper Protective protogen plushie"
		icon_state = "dominic_new"
		hitsound = initial(hitsound)
	else
		icon_state = "dominic_dildo"
		hitsound = null
	inhand_icon_state = null
	update_appearance()
	update_inhand_icon()

/obj/item/toy/plush/protective_protogen/examine(mob/user)
	. = ..()
	if(!inserted_item)
		. += span_purple("You can attach a dildo to this plushie.")
	else
		. += span_purple("Alt-click to remove the dildo.")

/obj/item/toy/plush/protective_protogen/update_desc()
	..()
	if(!inserted_item)
		desc = "A protective pink looking protogen plushie with quite the generous and defensive mindset, \
		a critter that will most likely always be around to make one feel better and cheer them up. \
		This is the emotional support you need when the real thing isn't around, perfect for spilling your thoughts and worries into, it's unbearably soft..."
	else
		desc = "A protective pink looking protogen plushie with quite the generous and defensive mindset, \
		a critter that will most likely always be around to make one feel better and cheer them up. \
		This is the emotional support you need when the real thing isn't around, perfect for spilling your thoughts and worries into, it's unbearably soft.. \
		The attached dildo seems to have changed into a cyan-colored knotted dick, and a hefty set of nuts. It looks and feels almost too real..."

/obj/item/toy/plush/protective_protogen/attack(mob/living/carbon/human/target, mob/living/carbon/human/user)
	if(!inserted_item)
		return ..()
	var/obj/item/clothing/sextoy/dildo/proxy = new(loc)
	proxy.name = name
	proxy.desc = desc
	proxy.icon = icon
	proxy.icon_state = icon_state
	. = proxy.attack(target, user)
	playsound(user, 'modular_skyrat/modules/emotes/sound/emotes/dwoop.ogg', 50, TRUE)
	qdel(proxy)

// Plush for Sharkoink
/obj/item/toy/plush/myra
	name = "\improper Noble dragon-shark plushie"
	desc = "Here to relieve you of your worries <b>and</b> your job!"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "myra" // sprited by xPokee
	attack_verb_simple = list("attack", "lay down the law to", "prbts!")
	attack_verb_continuous = list("attacks", "lays down the law to", "prbts!")
	squeak_override = list('modular_zubbers/code/modules/emotes/sound/voice/prbt.ogg' = 1)
	gender = FEMALE

/obj/item/toy/plush/vully
	name = "\improper Scarred Cyan Fox Plushie"
	desc = "A cute plushie ! Seeing him makes you want to snuggle him and fix all of his problems."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "vully"
	attack_verb_simple = list("slash","geckers!","snuggles")
	attack_verb_continuous = list("slashes","geckers!","snuggles")
	squeak_override = list('modular_zubbers/code/modules/emotes/sound/voice/fox_purr.ogg' = 1)
	gender = MALE

/obj/item/toy/plush/kare
	name = "\improper Evil Engineer Cabbit Plushie"
	desc = "A lovely plushie ! Seeing them makes you think: 'I can fix them!'."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "kare"
	attack_verb_simple = list("jumps at","squeaks!","hug")
	attack_verb_continuous = list("jumps at","squeaks!","hugs")
	squeak_override = list('modular_zubbers/sound/misc/squeakle.ogg' = 1)

/obj/item/toy/plush/caelo
	name = "\improper Off-Duty Doctor Moth Plushie"
	desc = "An awesome plushie ! Seeing him makes you feel safe on station."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "caelo"
	attack_verb_simple = list("squeak","blows a kiss at!","hug")
	attack_verb_continuous = list("squeaks","blows a kiss at!","hugs")
	squeak_override = list('modular_zubbers/sound/emotes/mothsqueak.ogg' = 1)

/obj/item/toy/plush/musky
	name = "\improper Smelly Ripped Plushie"
	desc = "A wretched plushie... Seeing them makes you gag."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "musky"
	attack_verb_simple = list("squeak","hiss!","hug")
	attack_verb_continuous = list("squeaks","hisses!","hugs")
	squeak_override = list('modular_zubbers/sound/misc/squeakle.ogg' = 1)

/obj/item/toy/plush/vanilla
	name = "\improper Devious Orange Cat Plushie"
	desc = "A jolly plushie ! Seeing her makes you both happy and very scared for your life."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "vanilla"
	attack_verb_simple = list("slash","hiss!","hug")
	attack_verb_continuous = list("slashes","hisses!","hugs")
	squeak_override = list('modular_zubbers/sound/emotes/yowl2.ogg' = 1)

/obj/item/toy/plush/katja
	name = "\improper Dreamy Shrimp Girl Plushie"
	desc = "A nice plushie ! Seeing her makes you realize how shrimple life is."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "katja"
	attack_verb_simple = list("slash","hiss!","hug")
	attack_verb_continuous = list("slashes","hisses!","hugs")
	squeak_override = list('modular_zubbers/sound/emotes/yowl2.ogg' = 1)

/obj/item/toy/plush/aurora
	name = "\improper Big Bunnygirl Plushie"
	desc = "A large plushie ! Seeing her makes you feel quite flustered."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "aurora"
	attack_verb_simple = list("prbts!","paw","hug")
	attack_verb_continuous = list("prbts!","paws","hugs")
	squeak_override = list('modular_zubbers/code/modules/emotes/sound/voice/prbt.ogg' = 1)

/obj/item/toy/plush/trinket
	name = "\improper Thingamajig Plushie"
	desc = "A neat plushie ! Seeing her makes you want to give her lots of gifts."
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "trinket"
	attack_verb_simple = list("hiss","scratch","hug")
	attack_verb_continuous = list("hisses","scratches","hugs")
	squeak_override = list('modular_zubbers/code/modules/emotes/sound/voice/prbt.ogg' = 1)

/obj/item/toy/plush/trinket/click_alt(mob/user)
	if(icon_state == "trinket")
		balloon_alert(user, "The plushie begins to sparkle!")
		icon_state = "trinket_sparkle"
		.=..()
	else
		balloon_alert(user, "The plushie stops sparkling.")
		icon_state = "trinket"
		.=..()
