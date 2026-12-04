/////////////
// INTENTS //
/////////////
// Handles all Axe-specific intents. You'll want to scroll down a little more (or CTRL+F to 'WEAPONS') to find the actual Axes.

// Cutting-specific intents.
	// Minimal armor penetration, but respectable slashing damage. Lacks a swing delay, which means it'll always hit right after clicking.
/datum/intent/axe/cut
	name = "cut"
	icon_state = "incut"
	blade_class = BCLASS_CUT
	attack_verb = list("cuts", "slashes")
	hitsound = list('sound/combat/hits/bladed/smallslash (1).ogg', 'sound/combat/hits/bladed/smallslash (2).ogg', 'sound/combat/hits/bladed/smallslash (3).ogg')
	animname = "cut"
	penfactor = AP_AXE_CUT
	swingdelay = 0
	misscost = 5
	item_damage_type = "slash"

// Chopping-specific intents.
	// Similar damage, but with higher armor penetration and a better chance to critically hit (on 'STRONG' intent). Swing-delayed.
/datum/intent/axe/chop
	name = "chop"
	icon_state = "inchop"
	blade_class = BCLASS_CHOP
	attack_verb = list("chops", "hacks")
	animname = "chop"
	hitsound = list('sound/combat/hits/bladed/genchop (1).ogg', 'sound/combat/hits/bladed/genchop (2).ogg', 'sound/combat/hits/bladed/genchop (3).ogg')
	penfactor = AP_AXE_CHOP
	swingdelay = 1
	misscost = 5
	item_damage_type = "slash"

/datum/intent/axe/chop/charged
	name = "overhead chop" // Battle- and Bearded Axe-specific variant of the 'CHOP' intent. Heavier armor penetration, but with a charge-up.
	penfactor = AP_HEAVYAXE_CHOP
	chargetime = 1

/datum/intent/axe/chop/great
	name = "great chop" // Unique two-tiled attack for Axes. Heavy armor-penetrating damage, at the cost of requiring a charge-up.
	damfactor = 1.2
	penfactor = AP_HEAVYAXE_CHOP
	reach = 2
	chargetime = 1

// Thrusting-specific intents.
	// Much more niche, but still present on certain Axes. Those spikes ain't just for show!
/datum/intent/axe/thrust
	name = "impale"
	blade_class = BCLASS_STAB
	attack_verb = list("stabs")
	animname = "stab"
	icon_state = "instab"
	reach = 2
	chargetime = 1
	warnie = "mobwarning"
	hitsound = list('sound/combat/hits/bladed/genstab (1).ogg', 'sound/combat/hits/bladed/genstab (2).ogg', 'sound/combat/hits/bladed/genstab (3).ogg')
	penfactor = AP_HEAVYAXE_STAB
	swingdelay = 1
	misscost = 10
	item_damage_type = "stab"

/datum/intent/pick
	name = "pick"
	penfactor = AP_PICK // Highest level of armor penetration for non-blunt attacks. Has the harshest swing delay, in exchange.
	icon_state = "inpick"
	attack_verb = list("picks","impales")
	hitsound = list('sound/combat/hits/pick/genpick (1).ogg', 'sound/combat/hits/pick/genpick (2).ogg')
	animname = "strike"
	blade_class = BCLASS_PICK
	chargetime = 0
	swingdelay = 3

/////////////
// WEAPONS //
/////////////
// Axe.
	// Hand-and-a-halfers that deliver heavy slashing damage.
	// This particular one's meant to be an inaccessable base for all the others, just in case something goes awry.
/obj/item/rogueweapon/axe
	name = "axe"
	desc = "Carve, cleave, and chop to your heart's intent."
	icon_state = "axe"
	force = DAMAGE_AXE
	force_wielded = DAMAGE_AXE_WIELD
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop)
	max_blade_int = INTEGRITY_STRONG
	max_integrity = INTEGRITY_STANDARD
	smeltresult = /obj/item/ingot/iron
	parrysound = "sword"
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	axe_cut = 18
	wdefense = MEDIOCRE_PARRY
	minstr = 6
	sellprice = 20

/obj/item/rogueweapon/axe/getonmobprop(tag)
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -12,"sy" = -10,"nx" = 12,"ny" = -10,"wx" = -8,"wy" = -7,"ex" = 3,"ey" = -9,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = -12,"sy" = 3,"nx" = 12,"ny" = 2,"wx" = -8,"wy" = 2,"ex" = 4,"ey" = 2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)
	return ..()

// Stone Axe.
	// Improvised tool made from stones and logs. Poor for actual combat, but decent enough for labor.
/obj/item/rogueweapon/axe/stone
	name = "stone axe"
	desc = "Hewn wood, steadfast thread, a chipped stone. A recipe to bend nature to your will."
	icon_state = "stoneaxe"
	force = DAMAGE_BAD_AXE
	force_wielded = DAMAGE_BAD_AXE_WIELD
	max_blade_int = 80
	max_integrity = 80
	wdefense = BAD_PARRY
	axe_cut = 15
	wbalance = EASY_TO_DODGE
	wlength = WLENGTH_SHORT
	smeltresult = /obj/item/ash //is a wooden log and a stone hammered in the top
	sellprice = 10

// Copper Axe.
	// Slightly better than the Stone Axe, but still inferior to the tools you'd find on your average Towner.
/obj/item/rogueweapon/axe/copper
	name = "copper hatchet"
	desc = "A hatchet hewn from history's earliest metals."
	icon_state = "chatchet"
	force = DAMAGE_BAD_AXE
	force_wielded = DAMAGE_BAD_AXE_WIELD
	max_blade_int = 120
	max_integrity = INTEGRITY_WORST
	minstr = 6
	smeltresult = /obj/item/ingot/copper
	wlength = WLENGTH_SHORT
	pickup_sound = 'sound/foley/equip/rummaging-03.ogg'
	sellprice = 15

// Iron Axe.
	// The most common type of Axe that you'd see. Still mostly a tool, but more than capable of chopping limbs off.
/obj/item/rogueweapon/axe/iron
	name = "iron axe"
	desc = "Tool, weapon, companion. Where others betray, iron remains loyal."
	icon_state = "axe"
	force = DAMAGE_AXE
	force_wielded = DAMAGE_AXE_WIELD
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop)
	max_blade_int = INTEGRITY_STRONG
	max_integrity = INTEGRITY_STANDARD
	smeltresult = /obj/item/ingot/iron
	parrysound = "sword"
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	axe_cut = 18
	wdefense = MEDIOCRE_PARRY
	minstr = 6
	sellprice = 20

// Steel Axe.
	// The Iron Axe's bigger brother. All-around better statistics, with additional access to the 'HEAVY CHOP' intent.
/obj/item/rogueweapon/axe/steel
	name = "steel axe"
	desc = "A bearded steel axe revered by dwarf, humen and elf alike. Performs much better than its iron counterpart."
	icon_state = "saxe"
	force = DAMAGE_AXE+3 //Superior as an one-handed option.
	force_wielded = DAMAGE_AXE_WIELD+2
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/chop/charged)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop)
	max_blade_int = INTEGRITY_STRONGEST
	max_integrity = INTEGRITY_STRONG
	smeltresult = /obj/item/ingot/steel
	resistance_flags = FIRE_PROOF
	wdefense = AVERAGE_PARRY
	minstr = 6
	sellprice = 35
	axe_cut = 20

// Battle Axe.
	// Highest wielded damage of any Axe, and (like its steeled cousin) inheritor of the 'HEAVY CHOP' intent.
/obj/item/rogueweapon/axe/battle
	name = "battle axe"
	desc = "A masterfully constructed ax, with additional weights in the form of ornate spikes and practical edges."
	icon_state = "battleaxe"
	force = DAMAGE_AXE
	force_wielded = DAMAGE_HEAVYAXE_WIELD
	max_blade_int = 500
	smeltresult = /obj/item/ingot/steel
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/chop/charged)
	parrysound = "sword"
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	minstr = 10 //meant to be a orc weapon or barbarian weapon
	max_blade_int = 200
	max_integrity = INTEGRITY_STRONG
	wdefense = AVERAGE_PARRY
	sellprice = 60

// Pickaxe.
	// A *literal* Pick-and-Axe combiweapon. Best of both worlds, excelling at both labor and combat.
/obj/item/rogueweapon/pick/paxe
	name = "pickaxe"
	desc = "An odd mix of a pickaxe front and a hatchet blade back, capable of being switched between."
	icon = 'icons/roguetown/weapons/32.dmi' // Pickaxe-axe; Technically both a tool and weapon, but it goes here due to weapon function.
	icon_state = "paxe" // Same stats as steel axe, but refactored for pickaxe quality purposes.
	force = DAMAGE_AXE
	force_wielded = DAMAGE_AXE_WIELD
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/pick)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop)
	wlength = WLENGTH_NORMAL
	max_blade_int = INTEGRITY_STRONGEST
	max_integrity = INTEGRITY_STRONGEST
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_BACK
	associated_skill = /datum/skill/combat/axesmaces
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = /obj/item/ingot/steel
	resistance_flags = FIRE_PROOF
	parrysound = list('sound/combat/parry/wood/parrywood (1).ogg', 'sound/combat/parry/wood/parrywood (2).ogg', 'sound/combat/parry/wood/parrywood (3).ogg')
	swingsound = BLADEWOOSH_MED
	wdefense = AVERAGE_PARRY
	minstr = 6
	sellprice = 50
	pickmult = 1.2 // It's a Pick...
	axe_cut = 15 // ...and an Axe!
	toolspeed = 2

// Greataxe, Iron.
	// A dedicaded two-handed Axe with a two-tile-ranged attack. Think of it as the polearmed equivalent of an Iron Axe.
/obj/item/rogueweapon/polearm/halberd/bardiche/woodcutter
	name = "woodcutter axe"
	desc = "The tool, weapon, and loyal companion of woodcutters. Able to chop mighty trees and repel the threats of the forest."
	icon_state = "woodcutter"
	icon = 'icons/roguetown/weapons/64.dmi'
	slot_flags = ITEM_SLOT_BACK
	bigboy = TRUE
	force = DAMAGE_AXE
	force_wielded = DAMAGE_HEAVYAXE_WIELD
	possible_item_intents = list(/datum/intent/axe/cut)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop/great)
	max_blade_int = 200
	max_integrity = INTEGRITY_STRONG
	smeltresult = /obj/item/ingot/iron
	parrysound = list('sound/combat/parry/wood/parrywood (1).ogg', 'sound/combat/parry/wood/parrywood (2).ogg', 'sound/combat/parry/wood/parrywood (3).ogg')
	swingsound = BLADEWOOSH_MED
	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	associated_skill = /datum/skill/combat/axesmaces
	wdefense = AVERAGE_PARRY
	dropshrink = 0.95
	minstr = 8
	axe_cut = 15
	sellprice = 20

// Greataxe, Steel.
	// Ditto, albeit for Steel Axes instead. Comes with both a two-tile-ranged attack and both Axe-specific stabbing intents. Very, very powerful.
/obj/item/rogueweapon/polearm/halberd/bardiche/warcutter
	name = "footman war axe"
	desc = "An enormous spiked axe. The ideal choice for a militiaman wanting to cut a fancy noble whoreson down to size."
	icon_state = "warcutter"
	icon = 'icons/roguetown/weapons/64.dmi'
	slot_flags = ITEM_SLOT_BACK
	force = DAMAGE_AXE
	force_wielded = DAMAGE_AXE_WIELD
	possible_item_intents = list(/datum/intent/axe/cut)
	max_blade_int = 200
	max_integrity = INTEGRITY_STRONG
	bigboy = TRUE
	smeltresult = /obj/item/ingot/iron
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop/great, /datum/intent/axe/thrust, /datum/intent/pick)
	parrysound = list('sound/combat/parry/wood/parrywood (1).ogg', 'sound/combat/parry/wood/parrywood (2).ogg', 'sound/combat/parry/wood/parrywood (3).ogg')
	swingsound = BLADEWOOSH_MED
	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	associated_skill = /datum/skill/combat/axesmaces
	dropshrink = 0.95
	minstr = 10
	wdefense = 3
	axe_cut = 15
	sellprice = 20

/obj/item/rogueweapon/polearm/halberd/bardiche/warcutter/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 5,"sy" = -2,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -2,"ex" = 5,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)
