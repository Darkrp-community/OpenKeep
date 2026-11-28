/datum/wound/bite
	name = "bite"
	bleed_rate = 0.5
	clotting_rate = 0.01
	clotting_threshold = 0.2
	whp = 30
	woundpain = 10
	sew_threshold = 50
	mob_overlay = "cut"
	can_sew = FALSE
	can_cauterize = TRUE
	passive_healing = 0.5
	embed_chance = 25 // i have no fucking idea why any psycho would make bite wounds get applied by items, but still

/datum/wound/bite/small
	name = "nip"
	bleed_rate = 0.25
	clotting_rate = 0.01
	clotting_threshold = 0.1
	whp = 15
	woundpain = 3
	embed_chance = 0

/datum/wound/bite/large
	name = "gnarly bite"
	whp = 40
	sewn_whp = 15
	bleed_rate = 1
	clotting_rate = 0.01
	clotting_threshold = 0.4
	woundpain = 15
	sewn_woundpain = 5
	passive_healing = 0
	embed_chance = 50
