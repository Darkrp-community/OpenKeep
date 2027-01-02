/*
The familytree subsystem is supposed to be a way to
assist RP by setting people up as related roundstart.
This relation can be based on role (IE king and prince
being father and son) or random chance.
*/
/*
NOTES: There is some areas of this
subsystem that can be more fleshed out
such as how right now a house is just
a bunch of names. Potentially this system
can be used to create family curses/boons that
effect all family members.
There is also a additional variable i placed
in human.dna called parent_mix that could be
used for intrigue but currently it has
no use, and nothing writes it.
*/
SUBSYSTEM_DEF(familytree)
	name = "familytree"
	flags = SS_NO_FIRE

	/*
	The family that kings, queens, and princes
	are automatically placed into. Has no other
	real function.
	*/
	var/datum/heritage/ruling_family
	/*
	The other major houses of Rockhill.
	Id say think Shrouded Isle families but
	smaller.
	*/
	var/list/families = list()

	var/list/family_queue = list()
	//Unmarried Newlywed and Full players, mapped to the name they spawned with. Kept after roundstart for late joiners.
	var/list/viable_spouses = list()
	//Each family member's Ancestors(), kept until a family changes: someone joins a house, marries, or a member's body is deleted.
	var/list/ancestors = list()
	//Child's weakref -> weakrefs of their blood parents, decided when the child joins. Only a late Full spouse is added afterwards. Adopted children have no entry. Weakrefs outlast deleted bodies.
	var/list/blood_parents = list()
	//These jobs are excluded from AddLocal()
	var/excluded_jobs = list(
		"Prince",
		"Consort",
		"King",
		"Inquisitor",
		"skeleton",
		"Death Knight",
		)

/datum/controller/subsystem/familytree/Initialize()
	ruling_family = new /datum/heritage()
	//The King and Consort are always the princes' parents
	ruling_family.top_generation = 2
	//Roundstart families are built
	SSticker.OnRoundstart(CALLBACK(src, PROC_REF(BuildRoundstartFamilies)))
	return ..()

/*
Every human a job spawns comes through here. Decides who takes part,
then queues them at roundstart or places them on arrival.
*/
/datum/controller/subsystem/familytree/proc/AddLocal(mob/living/carbon/human/H)
	//Immortals & Excluded jobs
	if(!H?.mind || H.familytree_pref == FAMILY_NONE || H.family_datum || (H.job in excluded_jobs) || H.age == AGE_IMMORTAL || istype(H, /mob/living/carbon/human/dummy))
		return
	if(H.familytree_pref == FAMILY_FULL && H.virginity) // reroutes virgin jobs set 'full' to single
		H.familytree_pref = FAMILY_SINGLE
	//A late spouse has FAMILY_SPOUSE_WAIT from now to join them.
	H.mob_timers["spouse_wait"] = world.time
	if(family_queue)
		family_queue[H] = H.real_name
	else if(H.familytree_pref == FAMILY_SINGLE)
		AssignToHouse(H)
	else
		viable_spouses[H] = H.real_name
		MatchSpouse(H)
		if(H.spouse_mob)
			to_chat(H, span_nicegreen("<B>My spouse, [H.spouse_mob.real_name], is already here.</B>"))
			to_chat(H.spouse_mob, span_nicegreen("<B>My spouse, [H.real_name], arrives from Kingsfield.</B>"))
		//Anyone who moved in with their spouse already has a house.
		if(H.familytree_pref == FAMILY_FULL && !H.household_datum)
			AssignToFamily(H)

// builds every roundstart family in one go once everyone has spawned in.

/datum/controller/subsystem/familytree/proc/BuildRoundstartFamilies()
	var/list/players = list()
	for(var/mob/living/carbon/human/H in family_queue)
		if(QDELETED(H) || !H.mind)
			continue
		players += H
		if(H.familytree_pref != FAMILY_SINGLE && !(H.job in excluded_jobs))
			viable_spouses[H] = family_queue[H]

	for(var/title in list("King", "Consort", "Prince"))
		for(var/mob/living/carbon/human/H in players)
			if(H.job != title)
				continue
			if(title == "Prince")
				ruling_family.AddToHouse(H, FAMILY_PROGENY)
			else if(!ruling_family.housename)
				ruling_family.ClaimHouse(H)
			else
				ruling_family.AddToHouse(H, H.gender == MALE ? FAMILY_FATHER : FAMILY_MOTHER)

	//couples first: players who named a spouse pick (1) before the others draw (2). Full players who couldn't get theirs draw last (3).
	for(var/pass in 1 to 3)
		for(var/mob/living/carbon/human/H in viable_spouses)
			if(!H.spouse_mob && !H.setspouse == (pass == 2) && (pass < 3 || H.familytree_pref == FAMILY_FULL))
				MatchSpouse(H, pass == 3)

	/*
	Full players next, each couple once from its anchor: the older partner, or on a tie the husband, or whoever is first in line in a same-sex couple. The anchor names the house.
	Generates houses top-down: units with an Old member (1), units who head grandparents (2), then units who head parents (3).
	Singles last, oldest first (4 to 6).
	*/
	var/list/units = list()
	for(var/mob/living/carbon/human/H in players)
		if(H.familytree_pref == FAMILY_NEWLYWED || (H.job in excluded_jobs))
			continue
		var/generation = FAMILY_LOWEST_GENERATION(H.age)
		if(H.familytree_pref == FAMILY_SINGLE)
			units[H] = generation + 3
			continue
		if(H.spouse_mob?.familytree_pref == FAMILY_FULL)
			var/partner_generation = FAMILY_LOWEST_GENERATION(H.spouse_mob.age)
			if(partner_generation < generation || (partner_generation == generation && (H.gender == H.spouse_mob.gender ? units[H.spouse_mob] : H.gender != MALE)))
				continue
			//An Adult partner makes them parents.
			if(generation > 1)
				generation = partner_generation
		units[H] = generation
	for(var/tier in 1 to 6)
		for(var/mob/living/carbon/human/H in units)
			if(units[H] != tier)
				continue
			if(tier > 3)
				AssignToHouse(H)
			else
				AssignToFamily(H)

	for(var/mob/living/carbon/human/H in players)
		H.TellFamily()
		H.ShowFamilyUI()
	family_queue = null

/*
Assigns the King, Consort and princes to the royal family.
*/
/datum/controller/subsystem/familytree/proc/AddRoyal(mob/living/carbon/human/H, status)
	if(family_queue)
		family_queue[H] = H.real_name
	else if(status == FAMILY_PROGENY)
		ruling_family.AddToHouse(H, status)
	else if(!ruling_family.housename)
		ruling_family.ClaimHouse(H)

/*
Assigns people as children of the major famlies of Rockhill.
They go where they would be blood, to the parents with the fewest children.
Singles who fit nowhere get one 20% foster roll. Full players are only placed as blood.
TODO: Old singles
*/
/datum/controller/subsystem/familytree/proc/AssignToHouse(mob/living/carbon/human/H)
	if(FAMILY_LOWEST_GENERATION(H.age) < 2)
		AssignAuntUncle(H)
		return
	var/child_couple = H.familytree_pref == FAMILY_FULL && !H.spouse_mob?.family_datum
	for(var/status in list(FAMILY_PROGENY, FAMILY_ADOPTED))
		if(status == FAMILY_ADOPTED && (H.familytree_pref == FAMILY_FULL || (H.age == AGE_MIDDLEAGED && AssignAuntUncle(H)) || !prob(20)))
			return
		//Adults go below the parents (G3) before they go among them (G2), where Full players always go.
		for(var/generation in (H.familytree_pref == FAMILY_FULL ? 2 : FAMILY_LOWEST_GENERATION(H.age)) to 2 step -1)
			var/list/chosen_parents = list()
			var/fewest_children
			for(var/datum/heritage/I in families)
				if(I == H.spouse_mob?.family_datum || I.top_generation >= generation || (status == FAMILY_ADOPTED && I.family.len <= 1))
					continue
				//Children by parent: a family parent's weakref, or the house for its heads' own.
				var/list/children_of = list()
				var/list/full_children = list()
				for(var/mob/living/carbon/human/M in I.family)
					if(I.family[M] != FAMILY_PROGENY && I.family[M] != FAMILY_ADOPTED)
						continue
					children_of[M.family_parent || I] += 1
					if(!M.family_parent && !M.household_datum && M.familytree_pref == FAMILY_FULL)
						full_children += WEAKREF(M)
				if(child_couple && full_children.len >= 2)
					continue
				for(var/parent in generation - I.top_generation == 2 ? full_children : list(I))
					var/children = children_of[parent]
					if(chosen_parents.len && children > fewest_children)
						continue
					if(status == FAMILY_PROGENY && !length(I.BloodParentsOf(H.dna.species, parent == I ? null : parent)))
						continue
					//Fewer children start a new list of chosen parents. A tie joins it.
					if(!chosen_parents.len || children < fewest_children)
						chosen_parents.Cut()
						fewest_children = children
					chosen_parents[parent] = I
			if(!chosen_parents.len)
				continue
			//tiebreak.
			var/chosen_parent = pick(chosen_parents)
			var/datum/heritage/chosen_house = chosen_parents[chosen_parent]
			if(chosen_parent != chosen_house)
				H.family_parent = chosen_parent
			chosen_house.AddToHouse(H, status)
			return

/*
Places a full player and their spouse, if they have one.
Couples without an old player first try to become a child
of a grandparent house. Otherwise they claim a house of their own.
*/
/datum/controller/subsystem/familytree/proc/AssignToFamily(mob/living/carbon/human/H)
	var/mob/living/carbon/human/partner = H.spouse_mob
	//Newlyweds never have blood children, even if their partner does
	var/partner_age = partner?.familytree_pref == FAMILY_FULL ? partner.age : null
	var/has_old = H.age == AGE_OLD || partner_age == AGE_OLD
	if(!has_old)
		AssignToHouse(H)
	var/datum/heritage/new_house
	if(!H.family_datum && H.dna.species.type != /datum/species/aasimar)
		testing("FAMTREE_NEWFAM")
		new_house = new /datum/heritage(H)
		//G1 with an Old member, or else the oldest generation both of them can head, so a unit with an Adult heads G2.
		new_house.top_generation = has_old ? 1 : max(FAMILY_HIGHEST_GENERATION(H.age), FAMILY_HIGHEST_GENERATION(partner_age))
		families += new_house
	if(partner_age == AGE_ADULT || (partner_age == AGE_MIDDLEAGED && (has_old || !new_house)))
		AssignToHouse(partner)
	if(partner)
		H.MarryTo(partner, TRUE)

/*
For marrying two people together based on spousename.
Newlyweds marry newlyweds and full players marry full players,
unless a newlywed and a full player chose each other in setspouse
Same-sex couples also have to choose each other, newlyweds and full players alike.
Players who forbid cross species marriage can only match with their own.
Leftover is for full players who couldn't get the one they named at roundstart: they draw from the other full players still single.
Late joiners only marry someone who chose them back, or as newlyweds who both named nobody, within FAMILY_SPOUSE_WAIT.
*/
/datum/controller/subsystem/familytree/proc/MatchSpouse(mob/living/carbon/human/H, leftover = FALSE)
	var/list/lovers = list()
	//Everyone in viable_spouses is unmarried, mapped to the name they spawned with.
	for(var/mob/living/carbon/human/L in viable_spouses)
		//Thats you dude, or they died waiting.
		if(L == H || L.stat == DEAD)
			continue
		//The queue is gone after roundstart, so H joined late and this one may have waited too long.
		if(!family_queue && world.time > L.mob_timers["spouse_wait"] + FAMILY_SPOUSE_WAIT)
			continue
		var/named = cmptext(H.setspouse, viable_spouses[L])
		//True love! They chose you and chose love them!
		if(named && cmptext(L.setspouse, viable_spouses[H]))
			lovers = list(L)
			break
		//Newlyweds who named someone else stay out of it, Full players can still be drawn by one who named nobody. Late joiners who named somebody only marry if they were named back.
		if((!leftover && ((L.setspouse && (named || L.familytree_pref == FAMILY_NEWLYWED)) || (H.setspouse && !named))) || H.gender == L.gender || H.familytree_pref != L.familytree_pref || (!family_queue && (named || H.familytree_pref == FAMILY_FULL)))
			continue
		//Someone who forbids cross species marriage only marries another species by a pick of their own.
		if(H.dna.species.type == L.dna.species.type || (L.cross_species_marriage && (named || H.cross_species_marriage)))
			//The one they named still comes first.
			if(leftover && named)
				lovers = list(L)
				break
			lovers += L
	//Success YOUR MARRIED!!!
	if(lovers.len)
		H.MarryTo(pick(lovers), TRUE)

/*
Assings people as uncles and aunts: a sibling of the
one who claimed the house. Maybe round robin or full rando at future
*/
/datum/controller/subsystem/familytree/proc/AssignAuntUncle(mob/living/carbon/human/H)
	//The houses with the fewest members.
	var/list/chosen_houses = list()
	var/fewest_members
	for(var/datum/heritage/I in families)
		//A sibling of the claimer shares the claimer's species and generation, which their age has to be able to hold.
		if(I.claimer_species != H.dna.species.type || !ISINRANGE(I.top_generation, FAMILY_HIGHEST_GENERATION(H.age), FAMILY_LOWEST_GENERATION(H.age)) || (chosen_houses.len && I.family.len > fewest_members))
			continue
		if(!chosen_houses.len || I.family.len < fewest_members)
			chosen_houses.Cut()
			fewest_members = I.family.len
		chosen_houses += I

	if(chosen_houses.len)
		//Ties are broken at random.
		var/datum/heritage/chosen_house = pick(chosen_houses)
		chosen_house.AddToHouse(H, FAMILY_SIBLING)
		return TRUE

/*
For admins to view EVERY FAMILY and see all the
akward and convoluted coding.
*/
/datum/controller/subsystem/familytree/proc/ReturnAllFamilies()
	. = ""
	//Every house in families was claimed and named, so none is skipped.
	for(var/datum/heritage/I in list(ruling_family) + families)
		. += I.FormatFamilyList()

/*
Whether parent is a blood parent of child, or a blood ancestor that many steps up. Both are weakrefs, so it still works past someone whose body is gone.
Decided when the child joined their house (see AddToHouse), or the parent did (see MarryTo).
*/
/datum/controller/subsystem/familytree/proc/IsBloodParent(datum/weakref/parent, datum/weakref/child, steps = 1)
	for(var/datum/weakref/blood in blood_parents[child])
		if(steps == 1 ? blood == parent : IsBloodParent(parent, blood, steps - 1))
			return TRUE
