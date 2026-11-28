/datum/wound/puncture
	name = "puncture"
	whp = 40
	sewn_whp = 20
	bleed_rate = 0.5
	sewn_bleed_rate = 0.04
	clotting_rate = 0.01
	sewn_clotting_rate = 0.01
	clotting_threshold = 0.2
	sewn_clotting_threshold = 0.03
	woundpain = 6
	sewn_woundpain = 3
	sew_threshold = 75
	mob_overlay = "cut"
	can_sew = TRUE
	can_cauterize = TRUE
	embed_chance = 100 //100% embedding because this is what you expect out of stabbing people

/datum/wound/puncture/small
	name = "small puncture"
	whp = 20
	sewn_whp = 10
	bleed_rate = 0.3
	sewn_bleed_rate = 0.02
	clotting_rate = 0.01
	sewn_clotting_rate = 0.01
	clotting_threshold = 0.1
	sewn_clotting_threshold = 0.01
	woundpain = 3
	sewn_woundpain = 1
	sew_threshold = 35
	embed_chance = 75 //smaller embed chance

/datum/wound/puncture/large
	name = "gaping puncture"
	whp = 40
	sewn_whp = 20
	bleed_rate = 1.25
	sewn_bleed_rate = 0.1
	clotting_rate = 0.01
	sewn_clotting_rate = 0.01
	clotting_threshold = 0.5
	sewn_clotting_threshold = 0.08
	woundpain = 15
	sewn_woundpain = 8
	sew_threshold = 100
	embed_chance = 125 //a little 25% embed bonus as a treat

/datum/wound/puncture/drilling
	name = "drilling"
	check_name = "<span class='bloody'><B>DRILLING</B></span>"
	severity = WOUND_SEVERITY_SUPERFICIAL
	whp = 40
	sewn_whp = 20
	bleed_rate = 1
	sewn_bleed_rate = 0.1
	clotting_rate = null
	clotting_threshold = null
	woundpain = 15
	sewn_woundpain = 8
	sew_threshold = 100
	passive_healing = 0
	sleep_healing = 0
	embed_chance = 0 //this is a surgical wound

/datum/wound/puncture/drilling/sew_wound()
	qdel(src)
	return TRUE

/datum/wound/puncture/drilling/cauterize_wound()
	qdel(src)
	return TRUE
