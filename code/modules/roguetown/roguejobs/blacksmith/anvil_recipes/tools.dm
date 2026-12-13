/datum/anvil_recipe/tools
	i_type = "Utilities"
	craftdiff = 1

/datum/anvil_recipe/tools/blankeys
	name = "Blank Key (x5)"
	recipe_name = "five blank keys"
	req_bar = /obj/item/ingot/iron
	appro_skill = /datum/skill/craft/engineering // To train engineering
	created_item = /obj/item/customblank
	createmultiple = TRUE
	createditem_num = 4
	craftdiff = 0

/datum/anvil_recipe/tools/chains
	name = "Chains (x3)"
	recipe_name = "three lengths of chain"
	req_bar = /obj/item/ingot/iron
	appro_skill = /datum/skill/craft/traps // To train trapmaking
	created_item = /obj/item/rope/chain
	createmultiple = TRUE
	createditem_num = 2
	craftdiff = 0

/datum/anvil_recipe/tools/cogiron
	name = "Cog (x3)"
	recipe_name = "three cogs of steel"
	req_bar = /obj/item/ingot/iron
	appro_skill = /datum/skill/craft/engineering // To train engineering
	created_item = /obj/item/roguegear
	createmultiple = TRUE
	createditem_num = 2
	craftdiff = 0

/datum/anvil_recipe/tools/cogstee
	name = "Cog (x4)"
	recipe_name = "four cogs of steel"
	req_bar = /obj/item/ingot/steel
	appro_skill = /datum/skill/craft/engineering // To train engineering
	created_item = /obj/item/roguegear
	createmultiple = TRUE
	createditem_num = 3

/datum/anvil_recipe/tools/cups
	name = "Cups (x3)"
	recipe_name = "three cups for drinking"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/reagent_containers/glass/cup
	createmultiple = TRUE
	createditem_num = 1
	craftdiff = 0

/datum/anvil_recipe/tools/frypan
	name = "frypan"
	recipe_name = "a pan for frying"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/cooking/pan
	craftdiff = 0

/datum/anvil_recipe/tools/gobletsteel
	name = "Goblets (x3)"
	recipe_name = "three goblets"
	req_bar = /obj/item/ingot/steel
	created_item = /obj/item/reagent_containers/glass/cup/steel
	createmultiple = TRUE
	createditem_num = 2
	craftdiff = 0

/datum/anvil_recipe/tools/gobletgold
	name = "Goblets (x3)"
	recipe_name = "three goblets of gold"
	req_bar = /obj/item/ingot/gold
	created_item = /obj/item/reagent_containers/glass/cup/golden
	createmultiple = TRUE
	createditem_num = 2
	craftdiff = 2

/datum/anvil_recipe/tools/gobletsilver
	name = "Goblets (x3)"
	recipe_name = "three goblets of silver"
	req_bar = /obj/item/ingot/silver
	created_item = /obj/item/reagent_containers/glass/cup/silver
	createmultiple = TRUE
	createditem_num = 2
	craftdiff = 2

/datum/anvil_recipe/tools/hammer
	name = "Hammer (+WS)"
	recipe_name = "a blacksmith's hammer"
	req_bar = /obj/item/ingot/iron
	additional_items = list(/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/hammer
	i_type = "Tools"

/datum/anvil_recipe/tools/hoe
	name = "Hoe (+2WS)"
	recipe_name = "a gardening hoe"
	req_bar = /obj/item/ingot/iron
	additional_items = list(/obj/item/grown/log/tree/stick,/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/hoe
	i_type = "Tools"

/datum/anvil_recipe/tools/storage/keyring
	name = "Keyrings (x3)"
	recipe_name = "three keyrings"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/storage/keyring
	createmultiple = TRUE
	createditem_num = 2
	craftdiff = 0

/datum/anvil_recipe/tools/lamptern
	name = "Lamptern"
	recipe_name = "a lamptern"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/flashlight/flare/torch/lantern

/datum/anvil_recipe/tools/locks
	name = "Lock (x5)"
	recipe_name = "five locks"
	req_bar = /obj/item/ingot/iron
	appro_skill = /datum/skill/craft/engineering // To train engineering
	created_item = /obj/item/customlock
	createmultiple = TRUE
	createditem_num = 4
	craftdiff = 0

/datum/anvil_recipe/tools/lockpicks
	name = "Lockpicks (x3)"
	recipe_name = "three lockpicks"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/lockpick
	createmultiple = TRUE
	createditem_num = 2
	craftdiff = 2

/datum/anvil_recipe/tools/lockpickring
	name = "Lockpickrings (x3)"
	recipe_name = "three lockpickrings"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/lockpickring
	createmultiple = TRUE
	createditem_num = 2
	craftdiff = 0

/datum/anvil_recipe/tools/mantrap
	name = "mantrap"
	recipe_name = "a mantrap"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/restraints/legcuffs/beartrap/crafted
	appro_skill = /datum/skill/craft/traps
	craftdiff = 0

/datum/anvil_recipe/tools/pick
	name = "Pick (+WS)"
	recipe_name = "a pick for digging"
	req_bar = /obj/item/ingot/iron
	additional_items = list(/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/pick
	i_type = "Tools"

/datum/anvil_recipe/tools/pitchfork
	name = "Pitchfork (+2WS)"
	recipe_name = "a pitchfork"
	req_bar = /obj/item/ingot/iron
	additional_items = list(/obj/item/grown/log/tree/stick,/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/pitchfork
	i_type = "Tools"

/datum/anvil_recipe/tools/sewingneedle
	name = "Sewing Needles (x3)"
	recipe_name = "three needles"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/needle
	createmultiple = TRUE
	createditem_num = 2 // They can be refilled with fiber now
	craftdiff = 0

/datum/anvil_recipe/tools/shovel
	name = "Shovel (+2WS)"
	recipe_name = "a shovel"
	req_bar = /obj/item/ingot/iron
	additional_items = list(/obj/item/grown/log/tree/stick,/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/shovel
	i_type = "Tools"

/datum/anvil_recipe/tools/sickle
	name = "Sickle (+WS)"
	recipe_name = "a sickle"
	req_bar = /obj/item/ingot/iron
	additional_items = list(/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/sickle
	i_type = "Tools"

/datum/anvil_recipe/tools/tongs
	name = "Tongs"
	recipe_name = "a pair of tongs"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/rogueweapon/tongs
	i_type = "Tools"

/datum/anvil_recipe/tools/handsaw
	name = "handsaw (+WS)"
	recipe_name = "a handsaw"
	req_bar = /obj/item/ingot/iron
	additional_items = list(/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/handsaw
	i_type = "Tools"

/datum/anvil_recipe/tools/chisel
	name = "chisel (x2) (+WS)"
	recipe_name = "a chisel"
	req_bar = /obj/item/ingot/iron
	additional_items = list(/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/chisel
	createmultiple = TRUE
	createditem_num = 2
	i_type = "Tools"

/datum/anvil_recipe/tools/torch
	name = "Torches (x5) (+CL)"
	recipe_name = "five torches"
	req_bar = /obj/item/ingot/iron
	additional_items = list(/obj/item/rogueore/coal)
	created_item = /obj/item/flashlight/flare/torch/metal
	createmultiple = TRUE
	createditem_num = 4
	craftdiff = 0

/datum/anvil_recipe/tools/pote
	name = "Iron Pot"
	recipe_name = "a cooking pot"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/reagent_containers/glass/bucket/pot
	craftdiff = 1

/datum/anvil_recipe/tools/hoe/copper
	name = "Hoe (+2WS)"
	recipe_name = "a gardening hoe"
	req_bar = /obj/item/ingot/copper
	additional_items = list(/obj/item/grown/log/tree/stick,/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/hoe/copper
	i_type = "Tools"

/datum/anvil_recipe/tools/sickle/copper
	name = "Sickle (+WS)"
	recipe_name = "a sickle"
	req_bar = /obj/item/ingot/copper
	additional_items = list(/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/sickle/copper
	i_type = "Tools"

/datum/anvil_recipe/tools/pitchfork/copper
	name = "Pitchfork (+2WS)"
	recipe_name = "a pitchfork"
	req_bar = /obj/item/ingot/copper
	additional_items = list(/obj/item/grown/log/tree/stick,/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/pitchfork/copper
	i_type = "Tools"

/datum/anvil_recipe/tools/pick/copper
	name = "Pick (+s)"
	recipe_name = "a pick for digging"
	req_bar = /obj/item/ingot/copper
	additional_items = list(/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/pick/copper
	i_type = "Tools"

/datum/anvil_recipe/tools/lamptern/copper
	name = "Lamptern"
	recipe_name = "a lamptern"
	req_bar = /obj/item/ingot/copper
	created_item = /obj/item/flashlight/flare/torch/lantern/copper

/datum/anvil_recipe/tools/hammer/copper
	name = "Hammer (+WS)"
	req_bar = /obj/item/ingot/copper
	recipe_name = "a metalsmith's hammer"
	additional_items = list(/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/hammer/copper
	i_type = "Tools"
