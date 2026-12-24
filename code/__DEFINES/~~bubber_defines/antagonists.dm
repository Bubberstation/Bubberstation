// Objective weights. If these fail to find a target,
// the antagonist will always get a gimmick obj.

/// Weight for a traitor to roll a prison breakout objective.
#define OBJECTIVE_BREAKOUT_WEIGHT 25
/// Chance for a traitor to receive a gimmick objective.
#define OBJECTIVE_GIMMICK_WEIGHT 0
/// Chance for a traitor to roll a steal objective
#define OBJECTIVE_STEAL_WEIGHT 40
/// Chance for a traitor to roll a heirloom steal objective
#define OBJECTIVE_HEIRLOOM_STEAL_WEIGHT 10
// The below have the exact same text. Good luck metagaming this
/// Chance to be forced to help another traitor escape
#define OBJECTIVE_HELP_ESCAPE_TRAITOR_WEIGHT 30
/// Chance to be forced to help a random person escape
#define OBJECTIVE_HELP_ESCAPE_WEIGHT 10

#define IS_WIREPRIEST(mob) (mob?.mind?.has_antag_datum(/datum/antagonist/wire_corrupted/wire_priest))
#define IS_WIRECORRUPTED(mob) (mob?.mind?.has_antag_datum(/datum/antagonist/wire_corrupted))

#define ANTAG_GROUP_WIREWEED "Wireweed Corrupted"
