/datum/wound/lash
	name = "lashing"
	whp = 40
	sewn_whp = 12
	bleed_rate = 1.6
	sewn_bleed_rate = 0.05
	clotting_rate = 0.02
	sewn_clotting_rate = 0.02
	clotting_threshold = 0.4
	sewn_clotting_threshold = 0.1
	woundpain = 12
	sewn_woundpain = 8
	sew_threshold = 50
	can_sew = TRUE
	can_cauterize = TRUE
	embed_chance = 25 //TINY embed chance because its kind of nonsensical

/datum/wound/lash/small
	name = "superficial lashing"
	whp = 30
	sewn_whp = 8
	bleed_rate = 0.6
	sewn_bleed_rate = 0.05
	clotting_rate = 0.02
	sewn_clotting_rate = 0.02
	clotting_threshold = 0.4
	sewn_clotting_threshold = 0.1
	woundpain = 8
	sewn_woundpain = 4
	sew_threshold = 30
	embed_chance = 0

/datum/wound/lash/large
	name = "excruciating lashing"
	whp = 80
	sewn_whp = 20
	bleed_rate = 4 //Intended for combat, might kill if used for punishment. Force can be controlled by not charging the whip lash fully.
	sewn_bleed_rate = 0.05
	clotting_rate = 0.02
	sewn_clotting_rate = 0.02
	clotting_threshold = 0.4
	sewn_clotting_threshold = 0.1
	woundpain = 25
	sewn_woundpain = 15
	sew_threshold = 75
	embed_chance = 50 //embed bonus
