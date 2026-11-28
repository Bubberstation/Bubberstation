/datum/controller/subsystem/train_controller/proc/update_tittle_screen()
	SStitle.change_title_screen('modular_zubbers/icons/fenysha_events/lobby/trainstation_v3.png')

	SSticker.set_lobby_music('modular_zubbers/sound/fenysha_events/trainstation_lobbymusic.ogg', override = TRUE)
	for(var/client/C in GLOB.clients)
		C?.playtitlemusic(volume_multiplier = 1)

/datum/controller/subsystem/train_controller/proc/announce_game()
	to_chat(world, span_boldnotice( \
		"[span_big("Trainstation mode - active")] \n \
		\n \
		The station will be replaced with a train, which is tasked with an important mission: to deliver a valuable cargo. \
		To do this, the train crew will have to guide the train across the trans-atlantic railway. \
		On the way to the goal, the train will face numerous threats and obstacles. \
		Drive the train and reach the final station. \n \
		\n \
		Event author: Fenysha, \n \
		Special thanks: Kierri, Mold, TYWONKA, V1S1Ti, Arturlang \n \
		Inspired by: The final station, Far: Lone Sails\
	"))


/datum/controller/subsystem/train_controller/proc/set_lobby_screen()
	SStitle.change_title_screen('modular_zubbers/icons/fenysha_events/lobby/trainstation_v3.png')
	return
