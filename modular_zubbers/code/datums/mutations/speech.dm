/datum/mutation/uwu
	name = "Uwuification"
	desc = "A mutation that causes the afflicted to speak in an overly cutesy manner."
	locked = TRUE
	instability = NEGATIVE_STABILITY_MINI
	quality = MINOR_NEGATIVE
	text_gain_indication = span_notice("You feel like nya-ing...")
	text_lose_indication = span_notice("The need to nya passes.")
	var/static/list/language_mutilation = list(
		"r" = "w",
		"l" = "w",
		"na" = "nya",
		"Na" = "Nya",
		"ne" = "nye",
		"Ne" = "Nye",
		"ni" = "nyi",
		"Ni" = "Nyi",
		"no" = "nyo",
		"No" = "Nyo",
		"nu" = "nyu",
		"Nu" = "Nyu",
		"thank" = "fank",
		"Thank" = "Fank",
		"R" = "W",
		"L" = "W",
		"NA" = "NYA",
		"NE" = "NYE",
		"NI" = "NYE",
		"NO" = "NYO",
		"NU" = "NYU",
		"THANK" = "FANK"
		)

/datum/mutation/uwu/New(datum/mutation/copymut)
	. = ..()
	AddComponent(/datum/component/speechmod, replacements = language_mutilation)
