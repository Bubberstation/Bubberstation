#define WIREPRIEST_EYE_FORCE_SPAWN_TIME (3 MINUTES)

// WIREWEED SIGNALS

/// From /obj/structure/wireweed/structure/proc/activate_ability() (src)
#define COMSIG_CORRUPTION_STRUCTURE_ABILITY_TRIGGERED "corruption_structure_ability_triggered"

/// From /mob/living/basic/wireweed/phaser/proc/phase_move_to(atom/target, nearby = FALSE)
#define COMSIG_PHASER_PHASE_MOVE "phaser_phase_move"
/// from /mob/living/basic/wireweed/phaser/proc/enter_nearby_closet()
#define COMSIG_PHASER_ENTER_CLOSET "phaser_enter_closet"

/// from /obj/structure/wireweed/structure/core/proc/rally_troops()
#define COMSIG_WIREWEED_CORE_RALLY "wireweed_core_rally"

#define COMSIG_MECHIVER_CONVERT "mechiver_convert"

#define COSMIG_CONTROLLER_SET_TARGET "wireweed_set_target"
