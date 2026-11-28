//NOTE: INTENT_HOTKEY_* defines are not actual intents!
//they are here to support hotkeys
#define INTENT_HOTKEY_LEFT  "left"
#define INTENT_HOTKEY_RIGHT "right"

//unarmed intent datum defines
#define INTENT_HELP			 /datum/intent/unarmed/help
#define INTENT_GRAB			 /datum/intent/unarmed/grab
#define INTENT_DISARM		 /datum/intent/unarmed/shove
#define INTENT_HARM			 /datum/intent/unarmed/punch

//mmb intent datums
#define INTENT_KICK		/datum/intent/kick
#define INTENT_STEAL	/datum/intent/steal
#define INTENT_BITE		/datum/intent/bite
#define INTENT_JUMP		/datum/intent/jump
#define INTENT_GIVE		/datum/intent/give
#define INTENT_SPELL	/datum/intent/spell

//used for all items that aren't weapons but have a blunt force
#define INTENT_GENERIC	 /datum/intent/hit
#define RANGED_FIRE		/datum/intent/shoot

//weapon intent datums
#define SWORD_CUT		 /datum/intent/sword/cut
#define SWORD_THRUST	 /datum/intent/sword/thrust
#define SWORD_CHOP		 /datum/intent/sword/chop //2h swords only
#define SWORD_STRIKE	 /datum/intent/sword/strike //mordhau grip

#define ELFSWORD_CUT		/datum/intent/sword/cut/elf
#define ELFSWORD_THRUST		/datum/intent/sword/thrust/elf

#define AXE_CUT				/datum/intent/axe/cut
#define AXE_CHOP			/datum/intent/axe/chop

#define POLEARM_BASH			/datum/intent/polearm/bash
#define POLEARM_SWING			/datum/intent/polearm/bash/swing
#define SPEAR_CUT			/datum/intent/polearm/cut

#define POLEARM_THRUST		/datum/intent/polearm/thrust
#define SPEAR_POKE			/datum/intent/polearm/thrust/poke
#define SPEAR_THRUST		/datum/intent/polearm/thrust/spear

#define MESSER_CHOP			/datum/intent/sword/chop/messer

#define OHAXE_STRIKE		/datum/intent/axe/cut/dwarf
#define OHAXE_THRUST		/datum/intent/axe/thrust/dwarf
#define OHAXE_SMASH			/datum/intent/axe/smash/dwarf
#define OHAXE_CHOP			/datum/intent/axe/chop/dwarf

#define BIGSWORD_CHOP		/datum/intent/sword/chop/bigsword
#define BIGSWORD_CUT		/datum/intent/sword/cut/bigsword

#define MACE_SMASH			/datum/intent/mace/smash
#define MACE_STRIKE			/datum/intent/mace/strike

#define DAGGER_CUT			/datum/intent/dagger/cut
#define DAGGER_THRUST		/datum/intent/dagger/thrust
#define ICEPICK_STAB		/datum/intent/dagger/icepick

#define MAUL_SMASH			/datum/intent/maul/smash
#define MAUL_STRIKE			/datum/intent/maul/strike

#define INTENT_FEED			/datum/intent/food

#define DUMP_INTENT			/datum/intent/pforkdump
#define TILL_INTENT			/datum/intent/till

#define ROD_CAST			/datum/intent/cast
#define ROD_REEL			/datum/intent/reel

#define INTENT_SPLASH		/datum/intent/splash
#define INTENT_POUR			/datum/intent/pour

//Kaizoku SNCA
#define MANCATCHER				/datum/intent/polearm/thrust/mancatcher
