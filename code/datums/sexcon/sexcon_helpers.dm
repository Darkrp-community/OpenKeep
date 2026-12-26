/datum/looping_sound/femhornylite
	mid_sounds = list('sound/vo/female/gen/se/horny1loop (1).ogg')
	mid_length = 470
	volume = 20
	extra_range = -4

/datum/looping_sound/femhornylitealt
	mid_sounds = list('sound/vo/female/gen/se/horny1loop (2).ogg')
	mid_length = 360
	volume = 20
	extra_range = -4

/datum/looping_sound/femhornymed
	mid_sounds = list('sound/vo/female/gen/se/horny2loop (1).ogg')
	mid_length = 420
	volume = 20
	extra_range = -4

/datum/looping_sound/femhornymedalt
	mid_sounds = list('sound/vo/female/gen/se/horny2loop (2).ogg')
	mid_length = 350
	volume = 20
	extra_range = -4

/datum/looping_sound/femhornyhvy
	mid_sounds = list('sound/vo/female/gen/se/horny3loop (1).ogg')
	mid_length = 440
	volume = 20
	extra_range = -4

/datum/looping_sound/femhornyhvyalt
	mid_sounds = list('sound/vo/female/gen/se/horny3loop (2).ogg')
	mid_length = 390
	volume = 20
	extra_range = -4

/mob/living
	var/can_do_sex = TRUE

/mob/living/carbon/human/MiddleMouseDrop_T(mob/living/target, mob/living/user)
	if(user.mmb_intent)
		return ..()
	if(!istype(target))
		return
	if(target != user)
		return
	if(!user.can_do_sex())
		to_chat(user, span_warning("I can't do this."))
		return
	if(stat == DEAD)
		log_combat(user, src, "tried to initiate sex with dead mob")
		to_chat(user, span_warning("That's a corpse..."))
		return
	if(stat != CONSCIOUS)
		log_combat(user, src, "tried to initiate sex with unconscious mob")
		to_chat(user, span_warning("They're asleep."))
		return
	if(cmode)
		log_combat(user, src, "tried to initiate sex with mob in combat mode")
		to_chat(user, span_warning("They're unwilling."))
		return FALSE
	user.sexcon.start(src)

/mob/living/proc/can_do_sex()
	return TRUE

/mob/living/carbon/human/proc/make_sucking_noise()
	if(gender == FEMALE)
		playsound(src, pick('sound/misc/mat/girlmouth (1).ogg','sound/misc/mat/girlmouth (2).ogg'), 25, TRUE, ignore_walls = FALSE)
	else
		playsound(src, pick('sound/misc/mat/guymouth (1).ogg','sound/misc/mat/guymouth (2).ogg','sound/misc/mat/guymouth (3).ogg','sound/misc/mat/guymouth (4).ogg','sound/misc/mat/guymouth (5).ogg'), 35, TRUE, ignore_walls = FALSE)

/mob/living/carbon/human/proc/get_highest_grab_state_on(mob/living/carbon/human/victim)
	var/grabstate = null
	if(r_grab && r_grab.grabbed == victim)
		if(grabstate == null || r_grab.grab_state > grabstate)
			grabstate = r_grab.grab_state
	if(l_grab && l_grab.grabbed == victim)
		if(grabstate == null || l_grab.grab_state > grabstate)
			grabstate = l_grab.grab_state
	return grabstate

/proc/add_cum_floor(turfu)
	if(!turfu || !isturf(turfu))
		return
	new /obj/effect/decal/cleanable/coom(turfu)

/// Yep, dick-biting code if you're a Kaizoku changeling. From Mono.
/proc/try_changeling_bite(mob/living/carbon/human/biter, mob/living/carbon/human/victim)
	if(biter.dna?.species?.name != "Changeling")
		return FALSE
	if(HAS_TRAIT(victim, TRAIT_MINCED))
		return FALSE
	if(!prob(15))
		to_chat(biter, span_info("You suppress the primal instinct, though this strain feels unnatural to your biology."))
		return FALSE
	victim.visible_message(span_danger("OH GODS! THAT FREEK TORE IT APART!"))
	to_chat(biter, span_danger("The fleshy taste drives you into a trance, involuntary, carnivorous hunger! Your jaws loosen!"))
	playsound(victim, 'sound/combat/dismemberment/dismem (1).ogg', 100, TRUE, ignore_walls = FALSE)
	log_combat(biter, victim, "bit the target's groin (Changeling bite)")
	ADD_TRAIT(victim, TRAIT_MINCED, TRAIT_GENERIC)
	victim.emote("scream")
	victim.apply_damage(80, BRUTE, BODY_ZONE_PRECISE_GROIN)
	victim.Stun(60)
	return TRUE
