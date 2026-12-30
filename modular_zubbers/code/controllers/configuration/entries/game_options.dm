/// Offsets the station time (in minutes) compared to the system clock
/datum/config_entry/number/shift_time_clock_offset
	default = 0
	min_val = 0
	max_val = 1439

/datum/config_entry/number/moon_budget
	default = 50
	integer = FALSE
	min_val = 0
