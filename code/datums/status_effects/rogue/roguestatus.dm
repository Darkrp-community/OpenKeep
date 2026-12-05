/datum/status_effect/stress
	status_type = STATUS_EFFECT_REFRESH

/datum/status_effect/stress/stressinsane
	id = "insane"
	effectedstats = list("constitution" = -2, "endurance" = -2, "speed" = -2, "fortune" = -2)
	alert_type = /atom/movable/screen/alert/status_effect/stress/stressinsane

/atom/movable/screen/alert/status_effect/stress/stressinsane
	name = "Insane"
	desc = "HELP ME. SOMEBODY. PLEASE. ANYONE."
	icon_state = "stressinsane"

/datum/status_effect/stress/stressinsane/on_apply()
	. = ..()
	if(iscarbon(owner))
		START_PROCESSING(SSprocessing, src)  //We keep track of time and spam insane messages
	return TRUE

/datum/status_effect/stress/stressinsane/on_remove()
	STOP_PROCESSING(SSprocessing, src) //We stop tracking time and spamming insane messages
	return ..()

/datum/status_effect/stress/stressinsane/tick()
	if(!iscarbon(owner))
		return
	var/mob/living/carbon/C = owner
	if(C.stress <= STRESS_INSANE)//Only spam while actually still insane
		return
	C.random_stress_message()

/datum/status_effect/stress/stressvbad
	id = "stressvbad"
	effectedstats = list("constitution" = -1,"endurance" = -2, "speed" = -2, "fortune" = -1)
	alert_type = /atom/movable/screen/alert/status_effect/stress/stressvbad

/atom/movable/screen/alert/status_effect/stress/stressvbad
	name = "Stressed"
	desc = "I can't focus! It's all starting to get to me."
	icon_state = "stressvbad"

/datum/status_effect/stress/stressbad
	id = "stressbad"
	effectedstats = list("speed" = -1)
	alert_type = /atom/movable/screen/alert/status_effect/stress/stressbad

/atom/movable/screen/alert/status_effect/stress/stressbad
	name = "Annoyed"
	desc = "I'm getting fed up."
	icon_state = "stressbad"

/datum/status_effect/stress/stressvgood
	id = "stressvgood"
	effectedstats = list("fortune" = 1)
	alert_type = /atom/movable/screen/alert/status_effect/stress/good/stressvgood

/atom/movable/screen/alert/status_effect/stress/good/stressvgood
	name = "Nirvana"
	desc = "My body is a temple, and my mind a garden."
	icon_state = "stressvgood"
