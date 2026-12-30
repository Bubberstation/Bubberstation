GLOBAL_VAR(public_log_directory)
GLOBAL_PROTECT(public_log_directory)
GLOBAL_VAR(master_public_log_file)


/proc/log_public_file(redacted_log_text, no_regex_needed)
	if(rustg_file_exists(GLOB.master_public_log_file) && !isnull(redacted_log_text))
		if(no_regex_needed)
			rustg_log_write(GLOB.master_public_log_file, "\[[time2text(world.timeofday)]\] : [redacted_log_text]\n", "false")
			return
		var/static/regex/stripping = regex(@"\((\w+)\)", "i")
		var/stripped_copy = replacetext(redacted_log_text, stripping, "redacted key")
		rustg_log_write(GLOB.master_public_log_file, "\[[time2text(world.timeofday)]\] : [stripped_copy]\n", "false")
