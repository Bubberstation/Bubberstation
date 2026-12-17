/area/trainstation
	icon = 'modular_zubbers/icons/fenysha_events/area/trainareas.dmi'
	icon_state = "trainstation13"

	var/affected_by_environment = FALSE

/* OUTDOOR AREAS */

/area/trainstation/outdoor
	name = "Railways"
	outdoors = TRUE
	requires_power = FALSE
	always_unpowered = TRUE
	min_ambience_cooldown = 2 MINUTES
	max_ambience_cooldown = 6 MINUTES

	allow_shuttle_docking = TRUE
	daylight = TRUE

/area/trainstation/outdoor/powered_light
	name = "Train station"
	requires_power = FALSE
	always_unpowered = TRUE
	power_light = TRUE
	min_ambience_cooldown = 2 MINUTES
	max_ambience_cooldown = 6 MINUTES

	allow_shuttle_docking = TRUE
	daylight = TRUE

/area/trainstation/outdoor/rails
	name = "Railways"
	icon_state = "rails"
	affected_by_environment = TRUE

/area/trainstation/outdoor/station
	name = "Station"

/area/trainstation/outdoor/station/radiosphere
	name = "The Radiosphere"
	icon_state = "radio"
	min_ambience_cooldown = 30 SECONDS
	max_ambience_cooldown = 1 MINUTES
	ambientsounds = list(
		'modular_zubbers/sound/fenysha_events/radiosphere_ambience1.ogg',
		'modular_zubbers/sound/fenysha_events/radiosphere_ambience2.ogg'
	)

/area/trainstation/outdoor/station/no_build
	area_flags = NOTELEPORT


/* INDOOR AREAS */

/area/trainstation/indoors
	min_ambience_cooldown = 1 MINUTES
	max_ambience_cooldown = 3 MINUTES

	allow_shuttle_docking = FALSE
	daylight = FALSE

/area/trainstation/indoors/radiosphere
	name = "The Radiosphere"
	icon_state = "radio"
	min_ambience_cooldown = 15 SECONDS
	max_ambience_cooldown = 30 SECONDS
	ambientsounds = list(
		'modular_zubbers/sound/fenysha_events/radiosphere_ambience1.ogg',
		'modular_zubbers/sound/fenysha_events/radiosphere_ambience2.ogg'
	)

/area/trainstation/indoors/station
	name = "Station"

/area/trainstation/indoors/station/controll
	name = "Magnetic interlock controll"
	requires_power = FALSE
	always_unpowered = FALSE
	power_environ = TRUE
	power_equip = TRUE
	power_light = TRUE
	min_ambience_cooldown = 2 MINUTES
	max_ambience_cooldown = 6 MINUTES

/area/trainstation/indoors/station/powered
	name = "Trainstation"
	requires_power = FALSE
	always_unpowered = FALSE
	power_environ = TRUE
	power_equip = TRUE
	power_light = TRUE
	min_ambience_cooldown = 2 MINUTES
	max_ambience_cooldown = 6 MINUTES

/area/trainstation/indoors/station/collapsed_lab
	name = "Collapsed Laboratory"
	icon_state = "soyuz"
	always_unpowered = FALSE
	power_environ = FALSE
	power_equip = FALSE
	power_light = TRUE
	requires_power = FALSE

/area/trainstation/indoors/station/collapsed_lab/caves
	name = "Caves"
	sound_environment = SOUND_ENVIRONMENT_CAVE
	min_ambience_cooldown = 45 SECONDS
	ambientsounds = list(
		'modular_zubbers/sound/fenysha_events/ambience/he_caves_moans1.ogg',
		'modular_zubbers/sound/fenysha_events/ambience/he_caves_moans2.ogg',
		'modular_zubbers/sound/fenysha_events/ambience/he_caves_moans3.ogg',
		'modular_zubbers/sound/fenysha_events/ambience/he_caves_moans4.ogg',
		'modular_zubbers/sound/fenysha_events/ambience/he_caves_rock1.ogg',
		'modular_zubbers/sound/fenysha_events/ambience/he_caves_rock2.ogg',
		'modular_zubbers/sound/fenysha_events/ambience/he_caves_rock3.ogg',
	)

/area/trainstation/indoors/station/collapsed_lab/cargo
	name = "Collapsed Cargo Bay"

/area/trainstation/indoors/station/collapsed_lab/facility
	name = "Facility Ruins"


/* TRAIN-RELATED AREAS */

/area/trainstation/indoors/train
	name = "Train car"
	icon_state = "train"

/area/trainstation/indoors/train/bathroom
	name = "Train lavatory"
	icon_state = "bathroom"

/area/trainstation/indoors/train/kitchen
	name = "Train kitchen"
	icon_state = "kitchen"

/area/trainstation/indoors/train/reustoran
	name = "Restaurant car"
	icon_state = "tea"

/area/trainstation/indoors/train/cook

	name = "Train kitchen"
	icon_state = "chef"

/area/trainstation/indoors/train/vip
	icon_state = "vip"

/area/trainstation/indoors/train/security
	name = "Security car"
	icon_state = "security"

/area/trainstation/indoors/train/medical
	name = "Medical car"
	icon_state = "medic"

/area/trainstation/indoors/train/cargo
	name = "Cargo car"
	icon_state = "maintenance"

/area/trainstation/indoors/train/containment
	name = "Containment car"
	icon_state = "maintenance"

/area/trainstation/indoors/train/reserch
	name = "Research car"
	icon_state = "soyuz"

/area/trainstation/indoors/train/server
	name = "Research car"
	icon_state = "soyuz"

// Individual car areas
/area/trainstation/indoors/train/vagon_1
	icon_state = "aux1"

/area/trainstation/indoors/train/vagon_2
	icon_state = "aux2"

/area/trainstation/indoors/train/vagon_3
	icon_state = "aux3"

/area/trainstation/indoors/train/vagon_4
	icon_state = "aux4"

/area/trainstation/indoors/train/vagon_5
	icon_state = "aux5"

/area/trainstation/indoors/train/vagon_6
	icon_state = "aux6"

/area/trainstation/indoors/train/vagon_7
	icon_state = "aux7"

/area/trainstation/indoors/train/vagon_8
	icon_state = "aux8"


/area/trainstation/indoors/train/conductor_1
	icon_state = "conductor1"

/area/trainstation/indoors/train/conductor_2
	icon_state = "conductor2"

/area/trainstation/indoors/train/conductor_3
	icon_state = "conductor3"

/area/trainstation/indoors/train/conductor_4
	icon_state = "conductor4"

/area/trainstation/indoors/train/conductor_5
	icon_state = "conductor5"

/area/trainstation/indoors/train/conductor_6
	icon_state = "conductor6"

/area/trainstation/indoors/train/conductor_7
	icon_state = "conductor7"

/area/trainstation/indoors/train/conductor_8
	icon_state = "conductor8"


/area/trainstation/indoors/train/tech_1
	icon_state = "main1"

/area/trainstation/indoors/train/tech_2
	icon_state = "main2"

/area/trainstation/indoors/train/tech_3
	icon_state = "main3"

/area/trainstation/indoors/train/tech_4
	icon_state = "main4"

/area/trainstation/indoors/train/tech_5
	icon_state = "main5"

/area/trainstation/indoors/train/tech_6
	icon_state = "main6"

/area/trainstation/indoors/train/tech_7
	icon_state = "main7"

/area/trainstation/indoors/train/tech_8
	icon_state = "main8"
