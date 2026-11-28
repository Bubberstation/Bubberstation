/datum/ai_movement/jps/npc
	max_pathing_attempts = 8

/datum/ai_controller/basic_controller/npc_civilian
	ai_movement = /datum/ai_movement/jps/npc
	behavior_tree_json = null
	behavior_nodes = list(/datum/bt_node/subtree/random_walk)

/datum/ai_controller/basic_controller/npc_military
	blackboard = list(
		BB_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
	)
	ai_movement = /datum/ai_movement/jps/npc
	behavior_tree_json = "code/datums/ai/basic_mobs/simple_ranged.bt.json"

/datum/ai_controller/basic_controller/npc_bandit
	blackboard = list(
		BB_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
	)
	ai_movement = /datum/ai_movement/jps/npc
	behavior_tree_json = "code/datums/ai/basic_mobs/simple_ranged.bt.json"

