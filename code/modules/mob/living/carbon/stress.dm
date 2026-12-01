/mob/proc/add_stress(event)
	return TRUE

/mob/proc/remove_stress(event)
	return TRUE

/mob/proc/update_stress()
	return TRUE

/mob/proc/adjust_stress(amt)
	return TRUE

/mob/proc/has_stress(event)
	return TRUE

/mob/living/carbon
	var/stress = 0
	var/list/stress_timers = list()
	var/oldstress = 1
	var/stressbuffer = 1
	var/list/negative_stressors = list()
	var/list/positive_stressors = list()
	var/atom/movable/screen/text/stress_popup
	var/atom/movable/screen/text/stress_message_blurb

/mob/living/carbon/proc/get_stress_popup_screen_position(horizontal_side = null, vertical_side = null)
	// Explicit 50/50 side and vertical picks to remove placement bias.
	if(!horizontal_side)
		horizontal_side = pick("left", "right")
	if(!vertical_side)
		vertical_side = pick("bottom", "top")
	var/x = (horizontal_side == "left") ? rand(2, 4) : rand(9, 11)
	var/y = (vertical_side == "bottom") ? rand(2, 4) : rand(10, 12)
	var/pixel_x = rand(0, 18)
	var/pixel_y = rand(0, 18)
	return "WEST+[x]:[pixel_x],SOUTH+[y]:[pixel_y]"

/mob/living/carbon/proc/show_stress_popup(message, text_color = "#FFFFFF", duration = 3 SECONDS, fade_time = 0.5 SECONDS, speed = 0.5, screen_position = null, text_alignment = "left")
	if(!client || !message)
		return
	if(stress_popup)
		client.screen -= stress_popup
		qdel(stress_popup)
		stress_popup = null
	if(!screen_position)
		screen_position = get_stress_popup_screen_position()
	var/style = "font-family: 'Pterra'; font-size: 12px; text-align: [text_alignment]; color: [text_color]; -dm-text-outline: 1px #000000;"
	var/atom/movable/screen/text/popup = ScreenText(null, "", screen_position, 96, 260)
	stress_popup = popup
	client.screen += popup
	INVOKE_ASYNC(src, PROC_REF(type_stress_popup), popup, message, style, speed)
	addtimer(CALLBACK(src, PROC_REF(clear_stress_popup), popup, fade_time), duration)

/mob/living/carbon/proc/type_stress_popup(atom/movable/screen/text/popup, message, style, speed = 0.5)
	if(!popup)
		return
	for(var/i in 1 to length(message) + 1)
		if(QDELETED(popup) || popup != stress_popup)
			return
		popup.maptext = MAPTEXT("<span style=\"[style]\">[html_encode(copytext(message, 1, i))]</span>")
		if(speed)
			sleep(speed)

/mob/living/carbon/proc/clear_stress_popup(atom/movable/screen/text/popup, fade_time = 0.5 SECONDS)
	if(!popup)
		return
	animate(popup, alpha = 0, time = fade_time, easing = EASE_OUT)
	addtimer(CALLBACK(src, PROC_REF(remove_stress_popup), popup), fade_time + 1)

/mob/living/carbon/proc/remove_stress_popup(atom/movable/screen/text/popup)
	if(!popup)
		return
	if(client)
		client.screen -= popup
	if(stress_popup == popup)
		stress_popup = null
	qdel(popup)

/mob/living/carbon/proc/get_stress_blurb_screen_position(horizontal_side = "left", vertical_side = "bottom")
	var/x = (horizontal_side == "left") ? rand(1, 3) : rand(9, 11)
	var/y = (vertical_side == "bottom") ? rand(2, 6) : rand(9, 13)
	var/pixel_x = rand(0, 20)
	var/pixel_y = rand(0, 20)
	return "WEST+[x]:[pixel_x],SOUTH+[y]:[pixel_y]"

/mob/living/carbon/proc/show_stress_blurb(message, duration = 3 SECONDS, fade_time = 3 SECONDS, screen_position = "WEST+2,SOUTH+2", text_alignment = "left")
	if(!client || !message)
		return
	if(stress_message_blurb)
		client.screen -= stress_message_blurb
		qdel(stress_message_blurb)
		stress_message_blurb = null
	var/style = "font-family: 'Pterra'; font-size: 12px; text-align: [text_alignment]; color: #ff0000; -dm-text-outline: 1px #000000;"
	var/atom/movable/screen/text/blurb = ScreenText(null, MAPTEXT("<span style=\"[style]\">[html_encode(message)]</span>"), screen_position, 96, 205)
	switch(text_alignment)
		if("center")
			blurb.maptext_x = -86
		if("right")
			blurb.maptext_x = -173
		else
			blurb.maptext_x = -12
	stress_message_blurb = blurb
	client.screen += blurb
	addtimer(CALLBACK(src, PROC_REF(clear_stress_blurb), blurb, fade_time), duration)

/mob/living/carbon/proc/clear_stress_blurb(atom/movable/screen/text/blurb, fade_time = 3 SECONDS)
	if(!blurb)
		return
	animate(blurb, alpha = 0, time = fade_time, easing = EASE_OUT)
	addtimer(CALLBACK(src, PROC_REF(remove_stress_blurb), blurb), fade_time + 1)

/mob/living/carbon/proc/remove_stress_blurb(atom/movable/screen/text/blurb)
	if(!blurb)
		return
	if(client)
		client.screen -= blurb
	if(stress_message_blurb == blurb)
		stress_message_blurb = null
	qdel(blurb)

/mob/living/carbon/proc/update_stress_visual(new_stress)
	if(!client)
		return
		
	var/fade_progress = 0
	if(new_stress < STRESS_VBAD)
		remove_client_colour(/datum/client_colour/stress_fade)
		return
	else
		fade_progress = clamp(((new_stress - STRESS_VBAD) / (STRESS_MAX - STRESS_VBAD)), 0, 0.6)

	var/datum/client_colour/stress_fade/active_fade
	for(var/datum/client_colour/CC in client_colours)
		if(istype(CC, /datum/client_colour/stress_fade))
			active_fade = CC
			break
			
	if(!active_fade)
		add_client_colour(/datum/client_colour/stress_fade)
		for(var/datum/client_colour/CC in client_colours)
			if(istype(CC, /datum/client_colour/stress_fade))
				active_fade = CC
				break

	if(!active_fade)
		return

	//Mutate the matrix directly
	var/list/matrix = active_fade.colour
	
	var/max_fade = 0.6
	var/progress = fade_progress / max_fade //Normalises back to 0-1
	
	//Standard luminance weights for human vision. Don't change unless you know what you are doing!
	var/lum_r = 0.299
	var/lum_g = 0.587
	var/lum_b = 0.114
	
	matrix[1] = 1 - (progress * (1 - lum_r))
	matrix[2] = progress * lum_r
	matrix[3] = progress * lum_r
	
	matrix[5] = progress * lum_g
	matrix[6] = 1 - (progress * (1 - lum_g))
	matrix[7] = progress * lum_g
	
	matrix[9] = progress * lum_b
	matrix[10] = progress * lum_b
	matrix[11] = 1 - (progress * (1 - lum_b))
	
	// Force the renderer to update with the newly mutated values
	update_client_colour()

/mob/living/carbon/update_stress()
	if(HAS_TRAIT(src, TRAIT_NOMOOD))
		stress = 0
		if(hud_used)
			if(hud_used.stressies)
				hud_used.stressies.update_icon(stress)
		return
	for(var/datum/stressevent/D in negative_stressors)
		if(D.timer)
			if(world.time > D.time_added + D.timer)
				adjust_stress(-1*D.stressadd)
				negative_stressors -= D
				qdel(D)
	for(var/datum/stressevent/D in positive_stressors)
		if(D.timer)
			if(world.time > D.time_added + D.timer)
				adjust_stress(-1*D.stressadd)
				positive_stressors -= D
				qdel(D)

	if(stress != oldstress)
		if(stress > oldstress)
			to_chat(src, "<span class='red'>I gain stress.</span>")
		else
			to_chat(src, "<span class='green'>I gain peace.</span>")
		for(var/datum/status_effect/stress/i in status_effects)
			remove_status_effect(i)
		switch(stress)
			if(STRESS_VGOOD)
				apply_status_effect(/datum/status_effect/stress/stressvgood)
			if(STRESS_BAD to STRESS_VBAD)
				apply_status_effect(/datum/status_effect/stress/stressbad)
			if(STRESS_VBAD to STRESS_INSANE)
				show_stress_popup("I'm getting at my limit...", "#ff5f5f")
				apply_status_effect(/datum/status_effect/stress/stressvbad)
			if(STRESS_INSANE to STRESS_MAX)
				show_stress_popup("I'M FREAKING OUT!!!", "#ff3e3e")
				apply_status_effect(/datum/status_effect/stress/stressinsane)
				mob_timers["next_stress_message"] = 0
				random_stress_message()
		if(hud_used)
			if(hud_used.stressies)
				hud_used.stressies.update_icon()
		update_stress_visual(stress)
		oldstress = stress

/mob/living/carbon/has_stress(event)
	var/amount
	for(var/datum/stressevent/D in negative_stressors)
		if(D.type == event)
			amount++
	for(var/datum/stressevent/D in positive_stressors)
		if(D.type == event)
			amount++
	return amount

/mob/living/carbon/add_stress(event)
	if(HAS_TRAIT(src, TRAIT_NOMOOD))
		return FALSE
	var/datum/stressevent/N = new event()
	var/countofus = 0
	if(N.stressadd > 0)
		for(var/datum/stressevent/D in negative_stressors)
			if(D.type == event)
				countofus++
				D.time_added = world.time
				if(N.stressadd > D.stressadd)
					D.stressadd = N.stressadd
	else
		for(var/datum/stressevent/D in positive_stressors)
			if(D.type == event)
				countofus++
				D.time_added = world.time
				if(N.stressadd < D.stressadd)
					D.stressadd = N.stressadd
	if(N.max_stacks) //we need to check if we should be added
		if(countofus >= N.max_stacks)
			return
	else //we refreshed the timer
		if(countofus >= 1)
			return
	if(N.stressadd > 0)
		negative_stressors += N
	else
		positive_stressors += N
	adjust_stress(N.stressadd)
	return TRUE

/mob/living/carbon/remove_stress(event)
	if(HAS_TRAIT(src, TRAIT_NOMOOD))
		return FALSE
	var/list/eventL
	if(islist(event))
		eventL = event
	for(var/datum/stressevent/D in negative_stressors)
		if(eventL)
			if(D.type in eventL)
				adjust_stress(-1*D.stressadd)
				negative_stressors -= D
				qdel(D)
		else
			if(D.type == event)
				adjust_stress(-1*D.stressadd)
				negative_stressors -= D
				qdel(D)
	for(var/datum/stressevent/D in positive_stressors)
		if(eventL)
			if(D.type in eventL)
				adjust_stress(-1*D.stressadd)
				positive_stressors -= D
				qdel(D)
		else
			if(D.type == event)
				adjust_stress(-1*D.stressadd)
				positive_stressors -= D
				qdel(D)
	return TRUE

/mob/living/carbon/proc/random_stress_message()
	if(mob_timers["next_stress_message"])
		if(world.time < mob_timers["next_stress_message"])
			return
	mob_timers["next_stress_message"] = world.time + rand(8 SECONDS, 14 SECONDS)
	var/stress_message_picked = pick_list("rt/stress_messages.json", "insanity")
	var/horizontal_side = pick("left", "right")
	var/vertical_side = pick("bottom", "top")
	var/text_alignment = (horizontal_side == "left") ? "left" : "right"
	show_stress_blurb(
		stress_message_picked,
		screen_position = get_stress_blurb_screen_position(horizontal_side, vertical_side),
		text_alignment = text_alignment
	)

//Test stuff below.

#ifdef TESTSERVER
/client/verb/add_stress()
	set category = "DEBUGTEST"
	set name = "stressBad"
	if(mob)
		mob.add_stress(/datum/stressevent/test)

/client/verb/remove_stress()
	set category = "DEBUGTEST"
	set name = "stressGood"
	if(mob)
		mob.add_stress(/datum/stressevent/testr)

/client/verb/filter1()
	set category = "DEBUGTEST"
	set name = "TestFilter1"
	if(mob)
		mob.remove_client_colour(/datum/client_colour/test1)
		mob.remove_client_colour(/datum/client_colour/test2)
		mob.remove_client_colour(/datum/client_colour/test3)
		mob.add_client_colour(/datum/client_colour/test1)

/client/verb/filter2()
	set category = "DEBUGTEST"
	set name = "TestFilter2"
	if(mob)
		mob.remove_client_colour(/datum/client_colour/test1)
		mob.remove_client_colour(/datum/client_colour/test2)
		mob.remove_client_colour(/datum/client_colour/test3)
		mob.add_client_colour(/datum/client_colour/test2)

/client/verb/filter3()
	set category = "DEBUGTEST"
	set name = "TestFilter3"
	if(mob)
		mob.remove_client_colour(/datum/client_colour/test1)
		mob.remove_client_colour(/datum/client_colour/test2)
		mob.remove_client_colour(/datum/client_colour/test3)
		mob.add_client_colour(/datum/client_colour/test3)

/client/verb/do_undesaturate()
	set category = "DEBUGTEST"
	set name = "TestFilterOff"
	if(mob)
		mob.remove_client_colour(/datum/client_colour/test1)
		mob.remove_client_colour(/datum/client_colour/test2)
		mob.remove_client_colour(/datum/client_colour/test3)

/client/verb/do_flash()
	set category = "DEBUGTEST"
	set name = "doflash"
	if(mob)
		var/turf/T = get_turf(mob)
		if(T)
			T.flash_lighting_fx(30)
#endif
