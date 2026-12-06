/obj/item/storage/eggbasket
	name = "egg basket"
	icon = 'modular/Neu_Farming/icons/farmtools.dmi'
	icon_state = "eggbasket"
	w_class = WEIGHT_CLASS_NORMAL
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	resistance_flags = FLAMMABLE
	max_integrity = 70
	dropshrink = 0.8

/obj/item/storage/eggbasket/Initialize(mapload)
	. = ..()
	if(!mapload)
		return
	for(var/obj/item/I in loc)
		if(istype(I, /obj/item/reagent_containers/food/snacks/egg))
			I.forceMove(src)
	update_icon()

/obj/item/storage/eggbasket/attack_right(mob/user)
	. = ..()
	if(.)
		return
	user.changeNext_move(CLICK_CD_BASIC)
	testing("yea144")
	var/datum/component/storage/STR = GetComponent(/datum/component/storage)
	var/list/things = STR.contents()
	if(things.len)
		testing("yea64")
		var/obj/item/reagent_containers/food/snacks/egg/I = pick(things)
		STR.remove_from_storage(I, get_turf(user))
		user.put_in_hands(I)

/obj/item/storage/eggbasket/ComponentInitialize()
	. = ..()
	var/datum/component/storage/STR = GetComponent(/datum/component/storage)
	STR.max_combined_w_class = 20
	STR.max_w_class = WEIGHT_CLASS_NORMAL
	STR.max_items = 9
	STR.click_gather = TRUE
	STR.attack_hand_interact = FALSE
	STR.collection_mode = COLLECT_EVERYTHING
	STR.dump_time = 0
	STR.allow_quick_gather = FALSE
	STR.allow_quick_empty = TRUE
	STR.allow_look_inside = TRUE
	STR.display_numerical_stacking = TRUE
	CANHOLD_STATIC(STR, typecacheof(list(/obj/item/reagent_containers/food/snacks/egg)))

/obj/item/storage/eggbasket/update_icon()
//	var/datum/component/storage/STR = GetComponent(/datum/component/storage)
//	var/list/things = STR.contents()
	switch(contents.len)
		if(0)
			icon_state = "[initial(icon_state)]"
			w_class = WEIGHT_CLASS_NORMAL
		if(1 to 3)
			icon_state = "[initial(icon_state)]1"
			w_class = WEIGHT_CLASS_BULKY
		if(4 to 6)
			icon_state = "[initial(icon_state)]2"
		else
			icon_state = "[initial(icon_state)]3"

/obj/item/storage/eggbasket/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.4,
"sx" = -4,
"sy" = -3,
"nx" = 6,
"ny" = -3,
"wx" = -2,
"wy" = -3,
"ex" = -1,
"ey" = -3,
"northabove" = 0,
"southabove" = 1,
"eastabove" = 1,
"westabove" = 0,
"nturn" = 0,
"sturn" = 0,
"wturn" = 0,
"eturn" = 0,
"nflip" = 8,
"sflip" = 0,
"wflip" = 0,
"eflip" = 8)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/sickle/kama
	possible_item_intents = list(/datum/intent/axe/cut,/datum/intent/axe/chop,MACE_STRIKE,/datum/intent/flailthresh)
	name = "kama"
	desc = "Originally created for the harvesting of rice, the kama has also found popularity as a commoner's weapon thanks to its axe-like design. On occasion, one is combined with a length of chain to make a kusari gama."
	icon_state = "kama"
	icon = 'icons/roguetown/kaizoku/weapons/32.dmi'
	associated_skill = /datum/skill/combat/axesmaces
	force = 15 // Same damage as Iron Swords with less integrity.
	force_wielded = 20
	max_blade_int = 100
	max_integrity = 200
	blade_dulling = DULLING_BASHCHOP
	wdefense = 4
