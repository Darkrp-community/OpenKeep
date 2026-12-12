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
	//Each family member's Ancestors(), kept until a family changes: someone joins or leaves a house, marries, or a member's body is deleted.
	var/list/ancestors = list()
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
	if(family_queue)
		family_queue[H] = H.real_name
	else if(H.familytree_pref == FAMILY_SINGLE)
		AssignToHouse(H)
	else if(H.familytree_pref == FAMILY_FULL)
		AssignToFamily(H)

// builds every roundstart family in one go once everyone has spawned in.

/datum/controller/subsystem/familytree/proc/BuildRoundstartFamilies()
	var/list/queue = family_queue
	var/list/players = list()
	var/list/royals = list()
	var/list/fulls = list()
	var/list/singles = list()
	var/list/viable_spouses = list()
	for(var/mob/living/carbon/human/H in queue)
		if(QDELETED(H) || !H.mind)
			continue
		players += H
		if(H.job in excluded_jobs)
			royals += H
		else if(H.familytree_pref == FAMILY_SINGLE)
			singles += H
		else
			if(H.familytree_pref == FAMILY_FULL)
				fulls += H
			viable_spouses[H] = queue[H]

	for(var/title in list("King", "Consort", "Prince"))
		for(var/mob/living/carbon/human/H in royals)
			if(H.job != title)
				continue
			if(title == "Prince")
				ruling_family.AddToHouse(H, FAMILY_PROGENY)
			else if(!ruling_family.housename)
				ruling_family.ClaimHouse(H)
			else
				ruling_family.AddToHouse(H, H.gender == MALE ? FAMILY_FATHER : FAMILY_MOTHER)

	//couples first: players who named a spouse pick before the others draw.
	for(var/named in list(TRUE, FALSE))
		for(var/mob/living/carbon/human/H in players)
			if(!!H.setspouse == named && (H in viable_spouses))
				MatchSpouse(H, viable_spouses)

	/*
	Full players next, each couple once from its anchor: the older partner, or the husband on a tie.
	The anchor names the house. Generates houses top-down starting with olds.
	*/
	var/list/units = list()
	var/list/ages = ALL_AGES_LIST
	for(var/mob/living/carbon/human/H in fulls)
		var/mob/living/carbon/human/partner = H.spouse_mob
		var/partner_age = partner?.familytree_pref == FAMILY_FULL ? partner.age : null
		if(partner_age)
			var/age_diff = ages.Find(H.age) - ages.Find(partner_age)
			if(age_diff < 0 || (!age_diff && H.gender != MALE))
				continue
		//Units with an Old member first, then units who head grandparents (G1), then units who head parents (G2). The anchor is the oldest, so an Old unit has an Old anchor.
		units[H] = H.age == AGE_OLD ? 1 : UnitGeneration(H) + 1
	for(var/tier in 1 to 3)
		for(var/mob/living/carbon/human/H in units)
			if(units[H] == tier)
				AssignToFamily(H)

	//singles last, oldest first.
	for(var/age in list(AGE_OLD, AGE_MIDDLEAGED, AGE_ADULT))
		for(var/mob/living/carbon/human/H in singles)
			if(H.age == age)
				AssignToHouse(H)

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
	var/adopted = FALSE
	var/list/chosen_parents = list()
	var/fewest_children
	var/list/children_of = list()
	var/list/full_children = list()
	for(var/pass in 1 to 4)
		var/grandchild = pass % 2
		if(pass == 3)
			if(H.familytree_pref == FAMILY_FULL || (H.age == AGE_MIDDLEAGED && AssignAuntUncle(H)) || !prob(20))
				return
			adopted = TRUE
		if(grandchild && (FAMILY_LOWEST_GENERATION(H.age) < 3 || H.familytree_pref == FAMILY_FULL))
			continue
		for(var/datum/heritage/I in families)
			if(I == H.spouse_mob?.family_datum || (!grandchild && I.top_generation == 2) || (adopted && I.family.len <= 1))
				continue
			children_of.Cut()
			full_children.Cut()
			for(var/mob/living/carbon/human/M in I.family)
				if(I.family[M] != FAMILY_PROGENY && I.family[M] != FAMILY_ADOPTED)
					continue
				children_of[M.family_parent || I] += 1
				if(!M.family_parent && !M.household_datum && M.familytree_pref == FAMILY_FULL)
					full_children += M
			if(child_couple && full_children.len >= 2)
				continue
			var/list/parents = (grandchild && I.top_generation == 1) ? full_children : list(I)
			for(var/parent in parents)
				var/datum/key = parent == I ? I : WEAKREF(parent)
				if(!key)
					continue
				var/children = children_of[key]
				if(chosen_parents.len && children > fewest_children)
					continue
				if(!adopted && !length(I.BloodParentsOf(H.dna.species, key == I ? null : key)))
					continue
				//Fewer children start a new list of chosen parents. A tie joins it.
				if(!chosen_parents.len || children < fewest_children)
					chosen_parents.Cut()
					fewest_children = children
				chosen_parents[key] = I
		if(chosen_parents.len)
			break

	if(!chosen_parents.len)
		return
	//tiebreak.
	var/chosen_parent = pick(chosen_parents)
	var/datum/heritage/chosen_house = chosen_parents[chosen_parent]
	if(chosen_parent != chosen_house)
		H.family_parent = chosen_parent
	chosen_house.AddToHouse(H, adopted ? FAMILY_ADOPTED : FAMILY_PROGENY)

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
		new_house.top_generation = UnitGeneration(H)
		families += new_house
	if(partner_age == AGE_ADULT || (partner_age == AGE_MIDDLEAGED && (has_old || !new_house)))
		AssignToHouse(partner)
	if(partner)
		H.MarryTo(partner)

/*
The generation a Full unit heads, from the ages of its Full members: G1 with an Old member, or else the oldest generation
both of them can head (see FAMILY_HIGHEST_GENERATION), so a unit with an Adult heads G2. A Newlywed spouse never has blood children, so doesn't count.
*/
/datum/controller/subsystem/familytree/proc/UnitGeneration(mob/living/carbon/human/anchor)
	var/mob/living/carbon/human/partner = anchor.spouse_mob
	var/partner_age = partner?.familytree_pref == FAMILY_FULL ? partner.age : null
	if(anchor.age == AGE_OLD || partner_age == AGE_OLD)
		return 1
	return max(FAMILY_HIGHEST_GENERATION(anchor.age), FAMILY_HIGHEST_GENERATION(partner_age))

/*
For marrying two people together based on spousename.
Newlyweds marry newlyweds and full players marry full players,
unless a newlywed and a full player chose each other in setspouse
Players who forbid cross species marriage can only match with their own.
*/
/datum/controller/subsystem/familytree/proc/MatchSpouse(mob/living/carbon/human/H, list/viable_spouses)
	var/list/lovers = list()
	//Everyone in viable_spouses is unmarried, mapped to the name they spawned with.
	for(var/mob/living/carbon/human/L in viable_spouses)
		//Thats you dude. Full couples are a man and a woman: the blood rules and the royal pairing assume a Father and a Mother.
		if(L == H || (H.familytree_pref == FAMILY_FULL && L.familytree_pref == FAMILY_FULL && H.gender == L.gender))
			continue
		var/named = H.setspouse == viable_spouses[L]
		//True love! They chose you and chose love them!
		if(named && L.setspouse == viable_spouses[H])
			lovers = list(L)
			break
		//A newlywed and a full player only marry if they chose each other.
		if(H.familytree_pref != L.familytree_pref)
			continue
		//Someone who forbids cross species marriage only marries another species by a pick of their own.
		var/cross_species = H.dna.species.type != L.dna.species.type
		if(H.setspouse)
			if(named && !L.setspouse && (!cross_species || L.cross_species_marriage))
				lovers += L
		//Newlyweds waiting for someone else stay out of it, Full players can still be drawn, and a pair across species needs both to allow it.
		else if(!(L.setspouse && L.familytree_pref == FAMILY_NEWLYWED) && (!cross_species || (H.cross_species_marriage && L.cross_species_marriage)))
			lovers += L
	//Success YOUR MARRIED!!!
	if(lovers.len)
		var/mob/living/carbon/human/lover = pick(lovers)
		viable_spouses -= lover
		viable_spouses -= H
		H.MarryTo(lover)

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
