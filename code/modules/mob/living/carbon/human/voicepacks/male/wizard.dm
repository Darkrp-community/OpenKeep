/datum/voicepack/male/wizard/get_sound(soundin, modifiers)
	var/used
	if(modifiers == "silenced")
		return ..()
	switch(soundin)
		if("chuckle")
			used = 'sound/vo/male/wizard/chuckle.ogg'
		if("clearthroat")
			used = list('sound/vo/male/wizard/clearthroat (1).ogg','sound/vo/male/wizard/clearthroat (2).ogg')
		if("cough")
			used = 'sound/vo/male/wizard/cough.ogg'
		if("embed")
			used = list('sound/vo/male/wizard/embed (1).ogg','sound/vo/male/wizard/embed (2).ogg')
		if("fatigue")
			used = 'sound/vo/male/wizard/fatigue.ogg'
		if("hmm")
			used = list('sound/vo/male/wizard/hmm (1).ogg','sound/vo/male/wizard/hmm (2).ogg')
		if("huh")
			used = 'sound/vo/male/wizard/huh.ogg'
		if("hum")
			used = list('sound/vo/male/wizard/hum (1).ogg','sound/vo/male/wizard/hum (2).ogg','sound/vo/male/wizard/hum (3).ogg')
		if("jump")
			used = 'sound/vo/male/wizard/jump.ogg'
		if("laugh")
			used = 'sound/vo/male/wizard/laugh.ogg'
		if("leap")
			used = 'sound/vo/male/wizard/leap.ogg'
		if("pain")
			used = list('sound/vo/male/wizard/pain (1).ogg','sound/vo/male/wizard/pain (2).ogg','sound/vo/male/wizard/pain (3).ogg','sound/vo/male/wizard/pain (4).ogg','sound/vo/male/wizard/pain (5).ogg')
		if("paincrit")
			used = list('sound/vo/male/wizard/paincrit (1).ogg','sound/vo/male/wizard/paincrit (2).ogg','sound/vo/male/wizard/paincrit (3).ogg')
		if("painscream")
			used = list('sound/vo/male/wizard/painscream (1).ogg','sound/vo/male/wizard/painscream (2).ogg','sound/vo/male/wizard/painscream (3).ogg')
		if("scream")
			used = 'sound/vo/male/wizard/scream.ogg'
	if(!used)
		used = ..(soundin, modifiers)
	return used
