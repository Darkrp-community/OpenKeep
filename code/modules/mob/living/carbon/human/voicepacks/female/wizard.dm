/datum/voicepack/female/wizard/get_sound(soundin, modifiers)
	var/used
	if(modifiers == "silenced")
		return ..()
	switch(soundin)
		if("chuckle")
			used = 'sound/vo/female/wizard/chuckle.ogg'
		if("fatigue")
			used = 'sound/vo/female/wizard/fatigue.ogg'
		if("giggle")
			used = 'sound/vo/female/wizard/giggle.ogg'
		if("huh")
			used = 'sound/vo/female/wizard/huh.ogg'
		if("laugh")
			used = 'sound/vo/female/wizard/laugh.ogg'
	if(!used)
		used = ..(soundin, modifiers)
	return used
