/datum/round_aspect
	var/name = "Round Aspect"
	var/description = "Uh oh."
	var/sekrit = FALSE // dictates whether the aspect should be revealed on round start. if FALSE it will be only revealed after the round has ended
	var/adminonly = FALSE // can only be forced by 'mins
	var/weight = 1 // 10+ - most common, 1 - least common
	// Yup, that's all they are. They're basically just hollow shells and don't do much by themselves.

/datum/round_aspect/proc/apply() // Instant thing that happens when it's chosen. Used for aspects that change one single var
	return

/proc/aspect_chosen(datum/round_aspect/aspect) // use to check if an aspects chosen
	return istype(SSticker.round_aspect, aspect)


/datum/round_aspect/normal
	name = "Nothing!"
	description = ""
	weight = 9

/datum/round_aspect/strongbums // these arent bums. these are fraggers.
	name = "Strong Beggars"
	description = "Life on the streets requires a lot of physical work, y'know."
	weight = 1

/datum/round_aspect/kingforareason
	name = "King for a Reason"
	description = "The previous ruler's reign was cut unfortunately short after his throat was ripped out. Praise be the new King!"
	weight = 1

/datum/round_aspect/somethinginthewater
	name = "Something in the Water"
	description = "The well water has tasted funny for weeks now."
	weight = 1

/datum/round_aspect/merchanthoarder
	name = "Greedy Bastard"
	description = "The merchant has been saving for a rainy day."
	weight = 1

/datum/round_aspect/favorsintherightplaces
	name = "Favors in the Right Places"
	description = "The merchant knows how to exploit people, the balloon is faster."
	weight = 1

/datum/round_aspect/sexless
	name = "Sexless"
	description = "Everyone in the town is a virgin due to a rumor of a 'Lover's Plague', strange."
	weight = 1

/datum/round_aspect/fulltreasury
	name = "Full Treasury"
	description = "The old ruler pinched every zenny. The coffers overflow."
	weight = 1

/datum/round_aspect/emptytreasury
	name = "Empty Treasury"
	description = "The previous ruler was a dick."
	weight = 1


/datum/round_aspect/volatilemarket
	name = "Volatile Market"
	description = "Prices swing like a drunkard's fist."
	weight = 1

/datum/round_aspect/faulty
	name = "Faulty Machines"
	description = "SCOMs may need some maintenance from time to time so they don't scramble their messages."
	weight = 1

/datum/round_aspect/drugparty
	name = "Town Party"
	description = "Ugh... what happened last night?"
	weight = 1

/datum/round_aspect/drunkparty
	name = "Town Party"
	description = "Ugh... what happened last night?"
	weight = 1

/datum/round_aspect/drunkgarrison
	name = "Delayed Inspection"
	description = "The Garrison is overdue on an inspection, hopefully they aren't too rowdy."
	weight = 1

/*
/datum/round_aspect/beggarking
	name = "Peasantry Revolutionized"
	description = "Well, the peasants revolted; and they won. Is this what you wanted? He looks like a fucking clown."
	weight = 1
*/

/datum/round_aspect/crippledbeggars
	name = "Crippled Beggars"
	description = "Due to a previous Lord's decree all beggars got their legs broken, that was a long time ago, and they have been training their arms."
	weight = 1
