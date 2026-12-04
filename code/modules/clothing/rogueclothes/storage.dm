/obj/item/storage/belt/rogue
	name = ""
	desc = ""
	icon = 'icons/roguetown/clothing/belts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/belts.dmi'
	icon_state = ""
	item_state = ""
	slot_flags = ITEM_SLOT_BELT
	w_class = WEIGHT_CLASS_NORMAL
	attack_verb = list("whips", "lashes")
	max_integrity = 300
	equip_sound = 'sound/blank.ogg'
	content_overlays = FALSE
	bloody_icon_state = "bodyblood"
	component_type = /datum/component/storage/concrete/roguetown/belt

/obj/item/storage/belt/rogue/attack_right(mob/user)
	var/datum/component/storage/CP = GetComponent(/datum/component/storage)
	if(CP)
		CP.rmb_show(user)
		return TRUE
	..()

/obj/item/storage/belt/rogue/leather
	name = "belt"
	desc = "A leather belt."
	icon_state = "leather"
	item_state = "leather"
	equip_sound = 'sound/blank.ogg'

/obj/item/storage/belt/rogue/leather/dropped(mob/living/carbon/human/user)
	..()
	var/datum/component/storage/STR = GetComponent(/datum/component/storage)
	if(STR)
		var/list/things = STR.contents()
		for(var/obj/item/I in things)
			STR.remove_from_storage(I, get_turf(src))

/obj/item/storage/belt/rogue/leather/assassin // Assassin's super edgy and cool belt can carry normal items (for poison vial, lockpick).
	component_type = /datum/component/storage/concrete/roguetown/belt/assassin

	populate_contents = list(
		/obj/item/reagent_containers/glass/bottle/rogue/poison,
		/obj/item/rogueweapon/knife/dagger/steel/profane,
		/obj/item/lockpick,
	)

//Bandit's belt starts with a simple needle and a key to their hideout.
/obj/item/storage/belt/rogue/leather/bandit
	populate_contents = list(
		/obj/item/needle/thorn,
		/obj/item/roguekey/bandit,
	)

//Mercs belt variants start with a bandage and a key to their guildhall.
/obj/item/storage/belt/rogue/leather/mercenary
	populate_contents = list(
		/obj/item/natural/cloth,
		/obj/item/roguekey/mercenary,
	)

/obj/item/storage/belt/rogue/leather/mercenary/shalal
	name = "shalal belt"
	icon_state = "shalal"
/obj/item/storage/belt/rogue/leather/mercenary/black
	name = "black belt"
	icon_state = "blackbelt"

/obj/item/storage/belt/rogue/leather/mason/PopulateContents()
	new /obj/item/storage/keyring/mason(src)

/obj/item/storage/belt/rogue/leather/sheriff/PopulateContents()
	new /obj/item/rogueweapon/knife/dagger/steel(src)
	new /obj/item/needle/thorn(src)
	new /obj/item/storage/keyring/captain(src)

/obj/item/storage/belt/rogue/leather/townwatch/PopulateContents()
	new /obj/item/rogueweapon/knife/dagger(src)
	new /obj/item/needle/thorn(src)
	new /obj/item/storage/keyring/guard(src)

/obj/item/storage/belt/rogue/leather/plaquegold
	name = "plaque belt"
	desc = "A belt with a golden plaque on its front."
	icon_state = "goldplaque"
	sellprice = 50

/obj/item/storage/belt/rogue/leather/shalal
	name = "shalal belt"
	icon_state = "shalal"
	sellprice = 5

/obj/item/storage/belt/rogue/leather/black
	name = "black belt"
	icon_state = "blackbelt"
	sellprice = 10

/obj/item/storage/belt/rogue/leather/plaquesilver
	name = "plaque belt"
	desc = "A belt with a silver plaque on its front."
	icon_state = "silverplaque"
	sellprice = 30

/obj/item/storage/belt/rogue/leather/hand
	name = "steel belt"
	desc = "A belt with a steel plate on its front."
	icon_state = "steelplaque"
	sellprice = 30

/obj/item/storage/belt/rogue/leather/rope
	name = "rope belt"
	desc = "A simple belt made of rope."
	icon_state = "rope"
	item_state = "rope"
	color = "#b9a286"
	component_type = /datum/component/storage/concrete/roguetown/belt/cloth

/obj/item/storage/belt/rogue/leather/rope/apprentice
	desc = "A rope dyed yellow serves as a belt for Makers Guilds apprentices."
	color = "#ac9a15"

/obj/item/storage/belt/rogue/leather/cloth
	name = "cloth sash"
	desc = "A simple cloth sash."
	icon_state = "cloth"
	component_type = /datum/component/storage/concrete/roguetown/belt/cloth

/obj/item/storage/belt/rogue/leather/cloth/lady
	color = "#575160"
/obj/item/storage/belt/rogue/leather/cloth/lady/Initialize()
	. = ..()
	new /obj/item/needle(src)

/obj/item/storage/belt/rogue/leather/cloth/tailor
	color = "#756889"
/obj/item/storage/belt/rogue/leather/cloth/tailor/Initialize()
	. = ..()
	new /obj/item/roguekey/tailor(src)
	new /obj/item/rogueweapon/knife/dagger(src)
	new /obj/item/needle(src)

/obj/item/storage/belt/rogue/leather/nitemaster
	color = "#cfabcb"
/obj/item/storage/belt/rogue/leather/nitemaster/Initialize()
	. = ..()
	new /obj/item/roguecoin/copper/pile (src)

/obj/item/storage/belt/rogue/pouch
	name = "pouch"
	desc = "Usually used for holding coins."
	icon = 'icons/roguetown/clothing/storage.dmi'
	mob_overlay_icon = null
	icon_state = "pouch"
	item_state = "pouch"
	lefthand_file = 'icons/mob/inhands/equipment/belt_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/equipment/belt_righthand.dmi'
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_NECK
	w_class = WEIGHT_CLASS_NORMAL
	attack_verb = list("whips", "lashes")
	max_integrity = 300
	equip_sound = 'sound/blank.ogg'
	content_overlays = FALSE
	bloody_icon_state = "bodyblood"
	component_type = /datum/component/storage/concrete/roguetown/coin_pouch

/obj/item/storage/belt/rogue/pouch/Initialize(mapload)
	. = ..()
	update_icon_state()

/obj/item/storage/belt/rogue/pouch/update_icon_state()
	. = ..()
	switch(initial(icon_state))
		if("pouch")
			icon_state = length(contents) ? "pouch" : "pouch_e"
		if("shotpouch")
			icon_state = length(contents) ? "shotpouch" : "shotpouch_e"

/obj/item/storage/belt/rogue/pouch/Entered(atom/movable/arrived, atom/old_loc)
	. = ..()
	update_icon_state()

/obj/item/storage/belt/rogue/pouch/Exited(atom/movable/gone, direction)
	. = ..()
	update_icon_state()

/obj/item/storage/belt/rogue/pouch/coins
	grid_height = 64
	grid_width = 32

/obj/item/storage/belt/rogue/pouch/coins/mid/Initialize()
	. = ..()
	var/obj/item/roguecoin/silver/pile/H = new(loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			qdel(H)
	var/obj/item/roguecoin/copper/pile/C = new(loc)
	if(istype(C))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, C, null, TRUE, TRUE))
			qdel(C)

/obj/item/storage/belt/rogue/pouch/coins/poor/Initialize()
	. = ..()
	var/obj/item/roguecoin/copper/pile/H = new(loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			qdel(H)
	if(prob(50))
		H = new(loc)
		if(istype(H))
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
				qdel(H)

/obj/item/storage/belt/rogue/pouch/coins/rich/Initialize()
	. = ..()
	var/obj/item/roguecoin/silver/pile/H = new(loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			qdel(H)
	H = new(loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			qdel(H)
	if(prob(50))
		H = new(loc)
		if(istype(H))
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
				qdel(H)

/obj/item/storage/belt/rogue/pouch/coins/veryrich/Initialize()
	. = ..()
	var/obj/item/roguecoin/gold/pile/H = new(loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			qdel(H)
	H = new(loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			qdel(H)
	if(prob(50))
		H = new(loc)
		if(istype(H))
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
				qdel(H)

/obj/item/storage/belt/rogue/pouch/bullets
	name = "shotpouch"
	desc = "A curious variant of the common pouch, intended to cradle smoother surprises."
	icon_state = "shotpouch"
	item_state = "shotpouch"
	populate_contents = list(
		/obj/item/ammo_casing/caseless/rogue/bullet,
		/obj/item/ammo_casing/caseless/rogue/bullet,
		/obj/item/ammo_casing/caseless/rogue/bullet,
	)

//Nitemaiden pouch
/obj/item/storage/belt/rogue/pouch/nitemaiden/PopulateContents()
	if(prob(50))
		new /obj/item/paper/feldsher_certificate(src)
	else
		new /obj/item/paper/feldsher_certificate/expired(src)
	new /obj/item/bath/soap(src)
	new /obj/item/roguecoin/copper/pile(src)

/obj/item/storage/belt/rogue/pouch/amazon/blowgun
	populate_contents = list(
		/obj/item/ammo_casing/caseless/rogue/dart/poison,
		/obj/item/ammo_casing/caseless/rogue/dart/poison,
		/obj/item/ammo_casing/caseless/rogue/dart/poison,
	)

/obj/item/storage/belt/rogue/pouch/burglar
	populate_contents = list(
		/obj/item/roguecoin/copper/pile,
		/obj/item/lockpick,
	)


/obj/item/storage/backpack/rogue/satchel
	name = "satchel"
	desc = "A bulky bag worn over the shoulder which can be used to hold many things."
	icon_state = "satchel"
	item_state = "satchel"
	icon = 'icons/roguetown/clothing/storage.dmi'
	lefthand_file = 'icons/mob/inhands/equipment/backpack_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/equipment/backpack_righthand.dmi'
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	resistance_flags = NONE
	max_integrity = 300
	equip_sound = 'sound/blank.ogg'
	bloody_icon_state = "bodyblood"
	alternate_worn_layer = UNDER_CLOAK_LAYER
	component_type = /datum/component/storage/concrete/roguetown/satchel

/obj/item/storage/backpack/rogue/satchel/heartfelt
	populate_contents = list(
		/obj/item/natural/feather,
		/obj/item/paper/heartfelt/random,
	)


/obj/item/storage/backpack/rogue/satchel/black
	color = CLOTHING_SOOT_BLACK

/obj/item/storage/backpack/rogue/attack_right(mob/user)
	var/datum/component/storage/CP = GetComponent(/datum/component/storage)
	if(CP)
		CP.rmb_show(user)
		return TRUE


/obj/item/storage/backpack/rogue/backpack
	name = "backpack"
	desc = "A bulky backpack worn on the back which can store many items."
	icon_state = "backpack"
	item_state = "backpack"
	icon = 'icons/roguetown/clothing/storage.dmi'
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK_L
	resistance_flags = NONE
	max_integrity = 300
	equip_sound = 'sound/blank.ogg'
	bloody_icon_state = "bodyblood"
	component_type = /datum/component/storage/concrete/roguetown/backpack

/obj/item/storage/backpack/rogue/satchel/surgbag
	name = "surgery bag"
	desc = "Contains all the phreakish devices one needs to cut a person up."
	item_state = "doctorbag"
	icon_state = "doctorbag"
	attack_verb = list("beats", "bludgeons")
	populate_contents = list(
		/obj/item/needle/blessed,
		/obj/item/rogueweapon/surgery/scalpel,
		/obj/item/rogueweapon/surgery/saw,
		/obj/item/rogueweapon/surgery/hemostat,
		/obj/item/rogueweapon/surgery/hemostat,
		/obj/item/rogueweapon/surgery/retractor,
		/obj/item/rogueweapon/surgery/bonesetter,
		/obj/item/rogueweapon/surgery/cautery,
		/obj/item/natural/worms/leech/parasite,
		/obj/item/rogueweapon/surgery/hammer,
	)
	component_type = /datum/component/storage/concrete/roguetown/surgery_bag

/obj/item/storage/belt/rogue/kaizoku/leather/daisho
	name = "daisho belt"
	desc = "A oil-boiled reinforced silk or leather belt used by Abyssariads for practicing Daisho."
	icon_state = "daisho"
	sellprice = 5
	icon = 'icons/roguetown/kaizoku/clothingicon/belts.dmi'
	mob_overlay_icon = 'icons/roguetown/kaizoku/clothing/belts.dmi'

/obj/item/storage/belt/rogue/kaizoku/leather/daisho/random/Initialize()
	color = RANDOM_PEASANT_DYES
	..()

/obj/item/storage/belt/rogue/kaizoku/leather/daisho/ninja/PopulateContents()
	new /obj/item/reagent_containers/food/snacks/fogdart(src)
	new /obj/item/reagent_containers/food/snacks/fogdart(src)
	new /obj/item/rogueweapon/tetsubishi(src)

/obj/item/storage/belt/rogue/kaizoku/leather/daisho/thunder
	name = "thunder daisho belt"
	color = CLOTHING_THUNDER

/obj/item/storage/belt/rogue/kaizoku/leather/daisho/storm
	name = "storm daisho belt"
	color = CLOTHING_STORM

/obj/item/storage/belt/rogue/kaizoku/leather/daisho/ocean
	name = "ocean daisho belt"
	color = CLOTHING_OCEAN

/obj/item/storage/belt/rogue/kaizoku/leather/daisho/island
	name = "island daisho belt"
	color = CLOTHING_ISLAND

/obj/item/storage/backpack/rogue/satchel/ninja/PopulateContents()
	new /obj/item/throwing_star/ninja(src)
