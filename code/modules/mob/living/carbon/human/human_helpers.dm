
/mob/living/carbon/human/proc/change_name(new_name)
	real_name = new_name

/mob/living/carbon/human/restrained(ignore_grab)
	. = ((wear_armor && wear_armor.breakouttime) || ..())

/mob/living/carbon/human/check_language_hear(language)
	var/mob/living/carbon/V = src
	if(!language)
		return
	if(wear_neck)
		if(istype(wear_neck, /obj/item/clothing/neck/roguetown/talkstone))
			return TRUE
	if(!has_language(language))
		if(has_flaw(/datum/charflaw/paranoid))
			V.add_stress(/datum/stressevent/paratalk)


/mob/living/carbon/human/canBeHandcuffed()
	if(get_num_arms(FALSE) >= 2)
		return TRUE
	else
		return FALSE

//gets assignment from ID or ID inside PDA or PDA itself
//Useful when player do something with computers
/mob/living/carbon/human/proc/get_assignment(if_no_id = "No id", if_no_job = "No job", hand_first = TRUE)

//gets name from ID or ID inside PDA or PDA itself
//Useful when player do something with computers
/mob/living/carbon/human/proc/get_authentification_name(if_no_id = "Unknown")
	return if_no_id

//repurposed proc. Now it combines get_id_name() and get_face_name() to determine a mob's name variable. Made into a separate proc as it'll be useful elsewhere
/mob/living/carbon/human/get_visible_name()
	var/face_name = get_face_name("")
	var/id_name = get_id_name("")
	if(name_override)
		return name_override
	if(face_name)
		if(id_name && (id_name != face_name))
			return "Unknown [(gender == FEMALE) ? "Woman" : "Man"]"
		return face_name
	if(id_name)
		return id_name
	return "Unknown"

//Returns "Unknown" if facially disfigured and real_name if not. Useful for setting name when Fluacided or when updating a human's name variable
/mob/living/carbon/human/proc/get_face_name(if_no_face="Unknown")
	if( wear_mask && (wear_mask.flags_inv&HIDEFACE) )	//Wearing a mask which hides our face, use id-name if possible
		return if_no_face
	if( head && (head.flags_inv&HIDEFACE) )
		return if_no_face		//Likewise for hats
	var/obj/item/bodypart/O = get_bodypart(BODY_ZONE_HEAD)
	if( !O || (HAS_TRAIT(src, TRAIT_DISFIGURED)) || !real_name || O.skeletonized )	//disfigured. use id-name if possible
		return if_no_face
	return real_name

//gets name from ID or PDA itself, ID inside PDA doesn't matter
//Useful when player is being seen by other mobs
/mob/living/carbon/human/proc/get_id_name(if_no_id = "Unknown")
	. = if_no_id	//to prevent null-names making the mob unclickable
	return

/mob/living/carbon/human/IsAdvancedToolUser()
	if(HAS_TRAIT(src, TRAIT_MONKEYLIKE))
		return FALSE
	return TRUE//Humans can use guns and such

/mob/living/carbon/human/reagent_check(datum/reagent/R)
	return dna.species.handle_chemicals(R,src)
	// if it returns 0, it will run the usual on_mob_life for that reagent. otherwise, it will stop after running handle_chemicals for the species.


/mob/living/carbon/human/can_track(mob/living/user)
	if(istype(head, /obj/item/clothing/head))
		var/obj/item/clothing/head/hat = head
		if(hat.blockTracking)
			return 0

	return ..()

/mob/living/carbon/human/can_use_guns(obj/item/G)
	. = ..()
	if(G.trigger_guard == TRIGGER_GUARD_NORMAL)
		if(HAS_TRAIT(src, TRAIT_CHUNKYFINGERS))
			to_chat(src, "<span class='warning'>My meaty finger is much too large for the trigger guard!</span>")
			return FALSE
	if(HAS_TRAIT(src, TRAIT_NOGUNS))
		to_chat(src, "<span class='warning'>I can't bring myself to use a ranged weapon!</span>")
		return FALSE

/mob/living/carbon/human/get_policy_keywords()
	. = ..()
	. += "[dna.species.type]"

/mob/living/carbon/human/can_see_reagents()
	. = ..()
	if(.) //No need to run through all of this if it's already true.
		return
	if(isclothing(glasses) && (glasses.clothing_flags & SCAN_REAGENTS))
		return TRUE
	if(isclothing(head) && (head.clothing_flags & SCAN_REAGENTS))
		return TRUE
	if(isclothing(wear_mask) && (wear_mask.clothing_flags & SCAN_REAGENTS))
		return TRUE

/mob/living/carbon/human/get_punch_dmg()
	var/damage = 12

	var/used_str = STASTR

	if(domhand)
		used_str = get_str_arms(used_hand)

	if(used_str >= 11)
		damage = max(damage + (damage * ((used_str - 10) * 0.3)), 1)

	if(used_str <= 9)
		damage = max(damage - (damage * ((10 - used_str) * 0.1)), 1)

	if(mind)
		if(mind.has_antag_datum(/datum/antagonist/werewolf))
			return 30

	return damage

/*
* Family Tree subsystem helpers
* I was tired of editing indvidual values
* across fluff.dm and death.dm so im simplifying
* the process. They check with these procs that
* i can edit from here. -IP
*/
/mob/living/carbon/human/proc/RomanticPartner(mob/living/carbon/human/H)
	return H && spouse_mob == H

/mob/living/carbon/human/proc/IsWedded()
	return !!spouse_mob

//Instead of putting the spouse variable everywhere its all funneled through this proc. Arranged means matched from their setup, not wed at an altar.
/mob/living/carbon/human/proc/MarryTo(mob/living/carbon/human/spouse, arranged = FALSE)
	if(!ishuman(spouse))
		return
	spouse_mob = spouse
	spouse.spouse_mob = src
	SSfamilytree.viable_spouses -= list(src, spouse)
	//Everyone's ancestors are worked out again from here on.
	SSfamilytree.ancestors.Cut()
	// Household = Married house / Family = Blood related
	var/mob/living/carbon/human/host = (household_datum || family_datum) ? src : spouse
	var/mob/living/carbon/human/newcomer = host == src ? spouse : src
	var/datum/heritage/house = host.household_datum || host.family_datum
	if(house && !house.family[newcomer])
		//In round marriages will always be 'step', unless arranged. No adult blood children are showing up the same day as their marriage...
		if(!SSfamilytree.family_queue && !arranged)
			newcomer.familytree_pref = FAMILY_NEWLYWED
		var/host_head = house.family[host] == FAMILY_FATHER || house.family[host] == FAMILY_MOTHER
		house.JoinByMarriage(newcomer, host_head ? (newcomer.gender == MALE ? FAMILY_FATHER : FAMILY_MOTHER) : FAMILY_INLAW)
		//A late Full spouse is also a blood parent of their partner's children already here, where age and species allow.
		if(house.CanBeBloodParent(newcomer))
			for(var/mob/living/carbon/human/child in house.family)
				if(SSfamilytree.IsBloodParent(WEAKREF(host), WEAKREF(child)))
					SSfamilytree.blood_parents[WEAKREF(child)] |= house.BloodParentsOf(child.dna.species, child.family_parent)
	if(!SSfamilytree.family_queue)
		for(var/mob/living/carbon/human/H in ReturnRelatives() | spouse.ReturnRelatives() | list(src, spouse))
			H.ShowFamilyUI()

/*
* Everyone this person has a relation to, mapped to the icon this person sees on them.
* Relations always go both ways, so these are also everyone who sees a relation to this person,
* and so everyone whose icons change when this person joins a house or marries.
* Every family member is checked: through married-in parents and spouses, a relative can be several houses away.
*/
/mob/living/carbon/human/proc/ReturnRelatives()
	. = list()
	for(var/datum/heritage/house in list(SSfamilytree.ruling_family) + SSfamilytree.families)
		for(var/mob/living/carbon/human/relative in house.family)
			//Someone in two houses is only worked out in their house by blood.
			if(relative.family_datum != house && relative.family_datum?.family[relative])
				continue
			var/state = relative.ReturnRelation(src, TRUE)
			if(state)
				.[relative] = state
