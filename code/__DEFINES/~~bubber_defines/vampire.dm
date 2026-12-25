/// Uncomment this to enable testing of Vampire features (such as vassalizing people with a mind instead of a client).
//#define VAMPIRE_TESTING
#if defined(VAMPIRE_TESTING) && defined(CIBUILDING)
	#error VAMPIRE_TESTING is enabled, disable this!
#endif

// Blood-level defines
/// Determines Vampire regeneration rate
#define BS_BLOOD_VOLUME_MAX_REGEN 700
/// The most vitae a vassal can hold. One drink from their master fills it.
#define VASSAL_VITAE_MAX 150
/// Once blood is this low, will enter a Frenzy
#define FRENZY_THRESHOLD_ENTER 25
/// Once blood is this high, will exit the Frenzy. Intentionally high, we want to kill the person we feed off of
#define FRENZY_THRESHOLD_EXIT 500
/// How much blood drained from the vampire each lifetick
#define VAMPIRE_PASSIVE_BLOOD_DRAIN 0.1
/// The number that incoming levels are divided by when comitting the Amaranth. Example: 2 would divide the victims level by 2, and give that to the diablerist
#define DIABLERIE_DIVISOR 1.5
/// Amount of vitae drunk from another player required to level up.
#define VITAE_GOAL_STANDARD 250
/// The most vitae a favorite vassal can hold.
#define FAVORITE_VASSAL_VITAE_MAX 250
/// Stamina damage multiplier for a favorite vassal. Vampires get 0.5.
#define FAVORITE_VASSAL_STAMINA_RESIST 0.85
/// How much vitae from one of their own vassals counts toward a vampire's next Rank before that vassal's blood is spent for a while.
#define VASSAL_RANK_VITAE_CAP 125

/// Default amount of damage the vampire's punch/kick damage increases with each level.
#define VAMPIRE_UNARMED_DMG_INCREASE_ON_RANKUP 0.5

/// How many starting levels do we want each one to have?
#define VAMPIRE_STARTING_LEVELS 3
/// How many free levels the vampire gets gradually.
#define VAMPIRE_FREE_LEVELS 3
/// Vampire's default stamina resist.
#define VAMPIRE_INHERENT_STAMINA_RESIST 0.5
/// A stamina crit on a vampire ends after this long
#define VAMPIRE_STAMCRIT_DURATION (5 SECONDS)

/// When do we warn them about their low blood?
#define VAMPIRE_LOW_BLOOD_WARNING 300

///light of this intensity causes rapid burn damage (high number because movable lights are weird)
/**so the problem is that movable lights ALWAYS have a luminosity of 0.5, regardless of power or distance, so even at the edge of the overlay they still do damage
 * at 0.6 being bright they'll still do damage and disable some abilities, but it won't be weaponized
 */
#define SHADOW_SPECIES_BRIGHT_LIGHT 0.6

/// Seconds in the life tick the per-tick costs are balanced around
#define VAMPIRE_LIFE_TICK_SECONDS 2

// how much to multiply the coffin size by mob_size
#define COFFIN_ENLARGE_MULT 0.5

// Humanity gains (The actual tracking lists and such are in the datum duh)
// These are supposed to be somewhat nontrivial, to the point of sometimes not being viable.
/// Hugging of separate people
#define HUMANITY_HUGGING_TYPE "hug"
/// Petting of separate animals
#define HUMANITY_PETTING_TYPE "pet"
/// Watching of art
#define HUMANITY_ART_TYPE "art"

#define HUMANITY_GAIN_TYPES list(HUMANITY_HUGGING_TYPE, HUMANITY_PETTING_TYPE, HUMANITY_ART_TYPE)

/// Starting Humanity
#define VAMPIRE_DEFAULT_HUMANITY 7
/// Below this humanity a vampire has no Blush of Life, looks deathly pale, and is fair game for hunters, chaplains and royalty
#define VAMPIRE_LOW_HUMANITY 7
/// At or below this humanity the deathly pale look shows from any distance, and the chapel burns them
#define VAMPIRE_HUMANITY_MONSTROUS 2

// Cooldown defines
/// Spam prevention for healing messages.
#define VAMPIRE_SPAM_HEALING (15 SECONDS)
#define VAMPIRE_SPAM_BLUSH_OF_LIFE (60 SECONDS)

#define VAMPIRE_SHARED_COOLDOWN_MIND (1<<10)

// Clan defines
#define CLAN_BRUJAH "Brujah Clan"
#define CLAN_TOREADOR "Toreador Clan"
#define CLAN_NOSFERATU "Nosferatu Clan"
#define CLAN_TREMERE "Tremere Clan"
#define CLAN_GANGREL "Gangrel Clan"
#define CLAN_VENTRUE "Ventrue Clan"
#define CLAN_MALKAVIAN "Malkavian Clan"
#define CLAN_TZIMISCE "Tzimisce Clan"
#define CLAN_HECATA "Hecata Clan"
#define CLAN_LASOMBRA "Lasombra Clan"

/// This Power can't be used in Torpor
#define BP_CANT_USE_IN_TORPOR (1<<0)
/// This Power can't be used in Frenzy.
#define BP_CANT_USE_IN_FRENZY (1<<1)
/// This Power can't be used with a stake in you
#define BP_CANT_USE_WHILE_STAKED (1<<2)

/// This Power can be used while heartless
#define BP_CAN_USE_HEARTLESS (1<<3)
/// This Power CAN be used while silver cuffed
#define BP_ALLOW_WHILE_SILVER_CUFFED (1<<4)

/// This is a Default Power that all Vampires get.
#define VAMPIRE_DEFAULT_POWER (1<<1)

/// This Power is a Toggled Power
#define BP_AM_TOGGLE (1<<0)
/// This Power is a Single-Use Power
#define BP_AM_SINGLEUSE (1<<1)
/// This Power has a Static cooldown
#define BP_AM_STATIC_COOLDOWN (1<<2)
/// This Power doesn't cost bloot to run while unconscious
#define BP_AM_COSTLESS_UNCONSCIOUS (1<<3)

///Called when a Vampire reaches Final Death.
#define COMSIG_VAMPIRE_FINAL_DEATH "vampire_final_death"
	///Whether the vampire should not be dusted when arriving Final Death
	#define DONT_DUST (1<<0)
/// Sent whenever vampires get a "natural" rank up.
#define COMSIG_SOL_RANKUP_VAMPIRES "sol_rankup_vampires"
/// Sent when tracking humanity gain progress: (type, subject)
#define COMSIG_VAMPIRE_TRACK_HUMANITY_GAIN "comsig_vampire_track_humanity_gain"
/// Called on the mind when a Vampire chooses a clan: (datum/antagonist/vampire, datum/vampire_clan)
#define COMSIG_VAMPIRE_CLAN_CHOSEN "vampire_clan_chosen"
#define COMSIG_VAMPIRE_ENTERS_FRENZY "vampire_enters_frenzy"
#define COMSIG_VAMPIRE_EXITS_FRENZY "vampire_exits_frenzy"
/// From base of /mob/living/simple_animal/attack_hand() and /mob/living/basic/attack_hand() when petting (non-combat): (mob/living/pet)
#define COMSIG_LIVING_PET_ANIMAL "living_pet_animal"
/// From base of carbon_defense.dm when hugging: (mob/living/carbon/hugged)
#define COMSIG_LIVING_HUG_CARBON "living_hug_carbon"
/// From base of /datum/element/art when appraising art: (atom/art_piece)
#define COMSIG_LIVING_APPRAISE_ART "living_appraise_art"
/// Sent from broadcast() after every radio hearer got the message: (list/radios, list/receive, atom/movable/virtualspeaker/virt, datum/language/language, message, frequency, frequency_name, frequency_color, list/spans, list/message_mods)
#define COMSIG_GLOB_RADIO_BROADCAST "!radio_broadcast"

/// Drinks blood the normal Vampire way.
#define VAMPIRE_DRINK_NORMAL "vampire_drink_normal"
/// Drinks blood but is snobby, refusing to drink from mindless
#define VAMPIRE_DRINK_SNOBBY "vampire_drink_snobby"

// Traits
/// Falsifies Health analyzer blood levels
#define TRAIT_BLUSH_OF_LIFE "blush_of_life"
/// For people in the middle of being staked
#define TRAIT_BEINGSTAKED "beingstaked"
/// This vampire is currently in a frenzy,
#define TRAIT_FRENZY "frenzy"
/// A clientless mob that still gets visible messages, so it can pass them on to someone (like a psychic projection to its body)
#define TRAIT_RELAYS_MESSAGES "relays_messages"
/// Hides TRAIT_GENELESS if it's only from the same sources as TRAIT_FAKEGENES.
#define TRAIT_FAKEGENES "fakegenes"
/// You have special interactions with vampires and the occult.
#define TRAIT_OCCULTIST "occultist"
/// The user is "vampire aligned" - i.e a vampire or vassal.
/// Basically just check for `HAS_MIND_TRAIT(user, TRAIT_VAMPIRE_ALIGNED)` instead of `IS_VAMPIRE(user) || IS_VASSAL(user)`
#define TRAIT_VAMPIRE_ALIGNED "vampire_aligned"
/// Entrancement works on this vampire-aligned mob, and it and Mesmerize last twice as long, unless the caster is in their household.
#define TRAIT_VAMPIRE_OBEDIENT "vampire_obedient"
/// Whoever this mob is grabbing has a harder time breaking free (Potence).
#define TRAIT_VAMPIRE_GRIP "vampire_grip"

// Trait sources
/// Source trait for all vampire traits
#define TRAIT_VAMPIRE "trait_vampire"
/// Source trait while Feeding
#define FEED_TRAIT "feed_trait"

#define FACTION_VAMPIRE "Vampire"
#define LANGUAGE_VAMPIRE "vampire"
#define LANGUAGE_VASSAL "vassal"
#define CAT_VAMPIRE "Vampire"
#define DOAFTER_SOURCE_ARCHIVE_OF_THE_KINDRED "doafter_archive_of_the_kindred"
#define DOAFTER_SOURCE_OMINOUS_RACK "doafter_ominous_rack"
#define LOG_CATEGORY_UPLINK_VAMPIRE "uplink-vampire"
#define POLL_IGNORE_VASSAL "vassal"

#define span_awe(str) ("<span class='awe'>" + str + "</span>")
#define span_vampire_master(str) ("<span class='vampire_master'>" + str + "</span>")

// Macros
/// Checks if the given mob is a vampire
#define IS_VAMPIRE(mob) (mob?.mind?.has_antag_datum(/datum/antagonist/vampire))
/// Checks if the given mob is a vassal
#define IS_VASSAL(mob) (mob?.mind?.has_antag_datum(/datum/antagonist/vassal))
#define IS_VAMPIRE_THRALL(mob) (mob?.mind?.has_antag_datum(/datum/antagonist/vampire_thrall))
#define IS_CURATOR(mob) istype(mob?.mind?.assigned_role, /datum/job/curator)
///Whether a mob is a Monster Hunter
#define IS_MONSTERHUNTER(mob) (FALSE)
#define IS_VAMPIRE_HUNTER(mob) (IS_CURATOR(mob) || IS_MONSTERHUNTER(mob))

#define VAMPIRE_SIGHT_COLOR_CUTOFF list(25, 8, 5)

#define VAMPIRE_BLACKLISTED_ROLES list( \
	JOB_CAPTAIN, \
	JOB_HEAD_OF_PERSONNEL, \
	JOB_HEAD_OF_SECURITY, \
	JOB_WARDEN, \
	JOB_SECURITY_OFFICER, \
	JOB_DETECTIVE, \
)

#define VAMPIRE_RESTRICTED_SPECIES list( \
	/datum/species/synthetic, \
	/datum/species/plasmaman, \
	/datum/species/shadow/nightmare, \
	/datum/species/abductor, \
	/datum/species/android, \
	/datum/species/golem, \
	/datum/species/shadow, \
	/datum/species/skeleton, \
	/datum/species/zombie, \
	/datum/species/mutant, \
	/datum/species/dullahan \
)
