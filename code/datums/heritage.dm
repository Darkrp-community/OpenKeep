/*
Family Defines
FAMILY_FATHER, FAMILY_MOTHER,
FAMILY_PROGENY, FAMILY_ADOPTED
The Familytree subsystem places
people into the heritage datum
and several people can share the
same heritage datum.
*/

/datum/heritage
	var/housename
	//The house claimer's species. AssignAuntUncle can give the claimer siblings of the same species.
	var/datum/species/claimer_species
	//Weakrefs of everyone who joined as a head Father or Mother
	var/list/heads = list()
	var/list/family = list()
	//The generation of the heads: 1 when they are grandparents, 2 when they are parents and their children can have none. This lets all ages marry eachother and see correct relations
	var/top_generation = 1
	//Child's weakref -> weakrefs of their blood parents, decided once when the child joins. Adopted children have no entry. Weakrefs outlast deleted bodies.
	var/list/blood_parents = list()

/datum/heritage/New(mob/living/carbon/human/progenator)
	if(progenator)
		ClaimHouse(progenator)

// Names the house after its first head, who belongs to it by blood.

/datum/heritage/proc/ClaimHouse(mob/living/carbon/human/person)
	housename = SurnameFormatting(person)
	claimer_species = person.dna.species.type
	AddToHouse(person, person.gender == MALE ? FAMILY_FATHER : FAMILY_MOTHER)

// Adds elgibile players to family

/datum/heritage/proc/AddToHouse(mob/living/carbon/human/person, status)
	//You are not a human. Get outta ere.
	if(!ishuman(person))
		testing("FAMTREE_ERROR:add1")
		return
	//Your already in the family. We dont have the system for more than one role.
	if(family[person])
		testing("FAMTREE_ERROR:add2")
		return
	//A child's blood parents are decided once, marriages don't change it. A child with none is adopted.
	if(status == FAMILY_PROGENY)
		var/list/blood = BloodParentsOf(person.dna.species, person.family_parent)
		if(blood.len)
			blood_parents[WEAKREF(person)] = blood
		else
			status = FAMILY_ADOPTED
	//True parentage intruge WIP
	//if(status == FAMILY_PROGENY)
	//	var/list/parents = ParentsOf(person.family_parent)
	//	if(parents.len)
	//		person.MixDNA(parents[1], parents.len > 1 ? parents[2] : null, override = TRUE)
	family[person] = status
	var/head = status == FAMILY_FATHER || status == FAMILY_MOTHER

// Now part of a family

	if(person.spouse_mob && (status == FAMILY_INLAW || (head && heads.len)))
		person.household_datum = src
	else
		person.family_datum = src
	if(head)
		heads += WEAKREF(person)
	//Everyone's ancestors are worked out from here
	SSfamilytree.ancestors.Cut()
	//Pairs the Lord+Consort, the only heads who join unmarried after another head. Same-sex royals share one role and stay unmarried.
	if(head && !person.spouse_mob && heads.len == 2)
		var/datum/weakref/first_ref = heads[1]
		var/mob/living/carbon/human/first = first_ref.resolve()
		if(first && !first.spouse_mob && family[first] != status)
			first.MarryTo(person)
	if(!SSfamilytree.family_queue && !person.spouse_mob)
		person.TellFamily()
		person.ShowFamilyUI()
		for(var/mob/living/carbon/human/H in person.ReturnRelatives())
			if(H.client && H.family_UI)
				H.client.images += person.RelationIcon(person.ReturnRelation(H))

// Returns relation based on looker > Lookee's family and household datums by degrees

/mob/living/carbon/human/proc/ReturnRelation(mob/living/carbon/human/looker)
	if(looker == src || !(family_datum || household_datum) || !(looker.family_datum || looker.household_datum))
		return

// RElations are worked out by closest shared ancestor 'Up' and then follows relations 'down' to find their relation
// Ex. Parent is 1 up, 0 down. Cousin is 2 up, 2 down.

	var/static/list/rank_of = list(
		list(16, 2, 6, 11), //Up 0: the looker, child, grandchild, great-grandchild
		list(1, 3, 8, 15), //Up 1: parent, sibling, nephew, kin
		list(5, 7, 9, 15), //Up 2: grandparent, uncle, cousin, kin
		list(10, 15, 15, 15) //Up 3: great-grandparent, kin
	)
	//Male, female and other wording. 16 is no relation.
	var/static/list/relation_words = list(
		list("father", "mother", "parent"),
		list("son", "daughter", "child"),
		list("sibling", "sibling", "sibling"),
		//Ranked above cousin: step-siblings also share their step-parent's parents.
		list("step-sibling", "step-sibling", "step-sibling"),
		list("grandfather", "grandmother", "grandparent"),
		list("grandson", "granddaughter", "grandchild"),
		list("uncle", "aunt", "parent's sibling"),
		list("nephew", "niece", "sibling's child"),
		list("cousin", "cousin", "cousin"),
		list("great-grandfather", "great-grandmother", "great-grandparent"),
		list("great-grandson", "great-granddaughter", "great-grandchild"),
		list("father in law", "mother in law", "parent in law"),
		list("son in law", "daughter in law", "child in law"),
		list("brother in law", "sister in law", "sibling in law"),
		list("kin", "kin", "kin")
	)
	/*
	Three pairs are measured: the looker and this person (1), the looker's spouse and this person (2),
	and the looker and this person's spouse (3). Through a spouse, the parent of the looker's spouse (pair 2, rank 1)
	is a parent in law (12), the spouse of the looker's child (pair 3, rank 2) a child in law (13),
	and a sibling either way a sibling in law (14). Anyone else, a step-sibling included, is kin (15).
	*/
	var/best = 16
	for(var/pair in 1 to 3)
		var/mob/living/carbon/human/me = pair == 2 ? looker.spouse_mob : looker
		var/mob/living/carbon/human/them = pair == 3 ? spouse_mob : src
		//A spouse is never measured against their own partner.
		if(QDELETED(me) || QDELETED(them) || me == them)
			continue
		var/list/my_up = me.Ancestors()[1]
		var/list/their_up = them.Ancestors()[1]
		for(var/node in my_up)
			if(isnull(their_up[node]))
				continue
			var/rank = rank_of[my_up[node] + 1][their_up[node] + 1]
			//Meeting at a parent instead of a parent group: the parent is a step-parent to one of them.
			if(rank == 3 && ismob(node))
				rank = 4
			if(pair > 1)
				rank = rank == 3 ? 14 : (rank == pair - 1 ? pair + 10 : 15)
			best = min(best, rank)
	if(best == 16)
		return
	var/list/words = relation_words[best]
	if((best == 2 || best == 6 || best == 11) && !Ancestors()[2][looker])
		words = list("adopted [words[1]]", "adopted [words[2]]", "adopted [words[3]]")
		//A royal child who is blood to neither royal parent, but shares this parent's species, is this parent's child from outside the marriage.
		if(best == 2 && family_datum == SSfamilytree.ruling_family && family_datum.family[src] == FAMILY_ADOPTED && looker.dna.species.type == dna.species.type)
			words = list("bastard", "bastard", "bastard")
	return span_nicegreen("<B>It's my [words[gender == MALE ? 1 : (gender == FEMALE ? 2 : 3)]].</B>")

/*
Everyone and every parent group this person descends from, to three generations up. Returns two lists: the steps up to each,
and those reached by blood at every step, at their fewest steps. Worked out once and kept until families change, see SSfamilytree.ancestors.
A parent group stands for a set of parents and is never a mob: a house for its heads' children, a family parent's weakref for their
children, and a head's weakref for that head's own parents, who aren't in the round.
A deleted body is dropped from its houses and its spouse (see the human Destroy), and weakrefs to it stop resolving, so no walk meets one.
*/
/mob/living/carbon/human/proc/Ancestors()
	. = SSfamilytree.ancestors[src]
	if(. || QDELETED(src))
		return
	var/list/up = list()
	up[src] = 0
	var/list/blood = list()
	blood[src] = TRUE
	var/list/generation = list(src)
	var/list/later = list()
	for(var/steps in 1 to 3)
		var/list/next_generation = later
		later = list()
		for(var/mob/living/carbon/human/H in generation)
			var/datum/heritage/house = H.family_datum
			var/role = house ? house.family[H] : null
			var/datum/group
			var/list/parents
			var/parent_steps = steps
			if(role == FAMILY_FATHER || role == FAMILY_MOTHER)
				group = WEAKREF(H)
			//An aunt or uncle shares the claimer's parents.
			else if(role == FAMILY_SIBLING && house.heads.len)
				group = house.heads[1]
			else if(role == FAMILY_PROGENY || role == FAMILY_ADOPTED)
				group = H.family_parent || house
				parents = house.ParentsOf(H.family_parent)
				if(!parents.len && H.family_parent)
					parents = house.ParentsOf()
					parent_steps++
					if(parent_steps <= 3 && (isnull(up[house]) || up[house] > parent_steps))
						up[house] = parent_steps
				if((!H.family_parent || parent_steps > steps) && parent_steps < 3)
					for(var/datum/weakref/head_ref in house.heads)
						if(!head_ref.resolve() && (isnull(up[head_ref]) || up[head_ref] > parent_steps + 1))
							up[head_ref] = parent_steps + 1
			if(group && (isnull(up[group]) || up[group] > steps))
				up[group] = steps
			if(parent_steps > 3)
				continue
			for(var/mob/living/carbon/human/parent in parents)
				//The fewest steps win, whichever way they are found first.
				if(isnull(up[parent]) || up[parent] > parent_steps)
					up[parent] = parent_steps
					if(parent_steps == steps)
						next_generation += parent
					else
						later += parent
				//By blood when every step is: past a family parent whose body is gone, from the child to that parent and from that parent to the head.
				if(up[parent] == parent_steps && blood[H] && (parent_steps == steps ? house.IsBloodParent(parent, H) : (house.IsBloodParent(H.family_parent, H) && house.IsBloodParent(parent, H.family_parent))))
					blood[parent] = TRUE
		generation = next_generation
	. = list(up, blood)
	SSfamilytree.ancestors[src] = .

/*
Takes a spouse into this house by marriage, (Household datum) in MarryTo.
They keep their house by blood (Family datum).
*/
/datum/heritage/proc/JoinByMarriage(mob/living/carbon/human/outsider, status, expel = FALSE)
	var/datum/heritage/old_house = outsider.family_datum
	if(old_house && expel)
		old_house.ExpelFromHouse(outsider)
	AddToHouse(outsider, status)
	to_chat(outsider, "Youve been accepted into the [housename] household.")

/*
Not used really, except for marriage overwriting another
*/
/datum/heritage/proc/ExpelFromHouse(mob/living/carbon/human/shunned)
	family.Remove(shunned)
	SSfamilytree.ancestors.Cut()
	to_chat(src, "Your no longer part of the [housename] household.")

/*
This proc returns text of each family house.
You may be wondering why i seperated this
from the List Family verb and it was to mass return
information from every family for the admin
ListAllFamlies verb.
*/
/datum/heritage/proc/FormatFamilyList()
	. = "<center>[housename ? "THE [uppertext(housename)] HOUSE" : "Nameless House"]:</center><BR>-----<br>"
	//prevents masked family members showing up unknown on tree
	for(var/mob/living/carbon/human/P in family)
		. += "<B><font color=#[COLOR_RED];text-shadow:0 0 10px #8d5958, 0 0 20px #8d5958, 0 0 30px #8d5958, 0 0 40px #8d5958, 0 0 50px #e60073, 0 0 60px #8d5958, 0 0 70px #8d5958;>\
			[P.real_name]</font></B> [capitalize(family[P])]<BR>"
	. += "----------<br>"


/*
The parents of a child of this house: their family parent and that parent's spouse, or else the heads and the heads' spouses.
A head's spouse is normally the other head. They only add someone when a head married into another house at the altar, and that spouse is a step-parent.
Empty when the family parent's body is gone.
*/
/datum/heritage/proc/ParentsOf(datum/weakref/family_parent)
	. = list()
	for(var/datum/weakref/parent_ref in family_parent ? list(family_parent) : heads)
		var/mob/living/carbon/human/parent = parent_ref.resolve()
		if(parent)
			. |= parent
			if(!QDELETED(parent.spouse_mob))
				. |= parent.spouse_mob

/*
Todo: Find a way to put speciscalculation and this together
*/
/datum/heritage/proc/BloodParentsOf(datum/species/child_species, datum/weakref/family_parent)
	. = list()
	for(var/mob/living/carbon/human/parent in ParentsOf(family_parent))
		if(!CanBeBloodParent(parent))
			continue
		var/partner_type = CanBeBloodParent(parent.spouse_mob) ? parent.spouse_mob.dna.species.type : null
		if(SpeciesCalculation(child_species.type, parent.dna.species.type, partner_type))
			. += WEAKREF(parent)

/*
Whether someone can be a blood parent in this house at all, to any child. 'N0ewlyweds' are never blood parents of their 'Full' partner's children for simplicy
*/
/datum/heritage/proc/CanBeBloodParent(mob/living/carbon/human/parent)
	if(QDELETED(parent) || !family[parent])
		return FALSE
	if(parent.familytree_pref == FAMILY_NEWLYWED && parent.household_datum == src)
		return FALSE
	if((family[parent] == FAMILY_FATHER || family[parent] == FAMILY_MOTHER) && top_generation < FAMILY_HIGHEST_GENERATION(parent.age))
		return FALSE
	return TRUE

/*
Whether parent is a blood parent of child, as decided when the child joined this house (see AddToHouse).
Either can be a mob, or the weakref of someone whose body is gone.
*/
/datum/heritage/proc/IsBloodParent(datum/parent, datum/child)
	var/datum/weakref/parent_ref = istype(parent, /datum/weakref) ? parent : parent.weak_reference
	var/datum/weakref/child_ref = istype(child, /datum/weakref) ? child : child.weak_reference
	if(!parent_ref || !child_ref)
		return FALSE
	var/list/blood = blood_parents[child_ref]
	return blood && (parent_ref in blood)

/*
Whether a child of child_type is blood to a parent of parent_type, raised with a partner of partner_type, by species alone.
With no partner, a lone parent can have the children of any pair they're allowed to have. basicly Special cases for Half elves
TODO: add darkelves?
*/
/datum/heritage/proc/SpeciesCalculation(child_type, parent_type, partner_type)
	//Each hybrid, and the pairs of parents who can have one. Half-elves are their own parent type.
	var/static/list/mixes = list(
		/datum/species/human/halfelf = list(list(/datum/species/human/northern, /datum/species/elf), list(/datum/species/human/northern, /datum/species/human/halfelf)),
		/datum/species/human/northern = list(list(/datum/species/human/northern, /datum/species/human/halfelf)),
		)
	//A lone parent passes on their own species, or a hybrid of a pair they are part of. Single parents (Human) can fesibly be blood to human or half-elf.
	if(!partner_type)
		if(child_type == parent_type)
			return TRUE
		for(var/list/pair in mixes[child_type])
			if(ispath(parent_type, pair[1]) || ispath(parent_type, pair[2]))
				return TRUE
		return FALSE
	//SOMEWHAT straightforward basic parentage. Checked both ways so the order of the parents doesnt matter.
	if((ispath(parent_type, partner_type) && ispath(child_type, parent_type)) || (ispath(partner_type, parent_type) && ispath(child_type, partner_type)))
		return TRUE
	//Whether the couple can have any child together: they are one species, or a pair in the table.
	var/fertile = ispath(parent_type, partner_type) || ispath(partner_type, parent_type)
	for(var/hybrid in mixes)
		for(var/list/pair in mixes[hybrid])
			if((ispath(parent_type, pair[1]) && ispath(partner_type, pair[2])) || (ispath(parent_type, pair[2]) && ispath(partner_type, pair[1])))
				if(hybrid == child_type)
					return TRUE
				fertile = TRUE
	return !fertile && child_type == parent_type

/*
Taken from marriage alter. This formats a name into its surname
*/
/datum/heritage/proc/SurnameFormatting(mob/living/carbon/human/person)
	//At roundstart, the name they spawned with, before job titles like Sir or Dame were added.
	var/spawn_name = SSfamilytree.family_queue?[person] || person.real_name
	var/index = findtext(spawn_name, " ")
	/*
	A name without a surname gets a random one. So does a title like
	" of wolves" or " the wolf", so it isn't inherited.
	remove this if you want "Skibbins of wolves" to
	have his bride become "Sarah of wolves".
	*/
	if(!index || findtext(spawn_name, " of ") || findtext(spawn_name, " the "))
		return trim(person.dna.species.random_surname())
	return trim(copytext(spawn_name, index))

/*
Currently unused. Replaces the surname of someone with
their houses surname. Essentially if Dan Jobbers became
Prince and his household name was "Glimmals" then he would
become Dan Glimmals.
*/
/datum/heritage/proc/ForceSurname(mob/living/carbon/human/person, surname2use = housename)
	if(findtext(person.real_name, surname2use))
		return
	//Alright now for the boring surname formatting.
	var/index = findtext(person.real_name, " ")
	var/firstname = person.real_name
	//Titles override the forced surname
	if(findtext(firstname, " of ") || findtext(firstname, " the "))
		return
	else
		person.change_name(copytext(firstname, 1,index))
	return person.change_name(firstname + surname2use)

/*
I made a attempt to put spouse mob into family datum
but the complications of creating new families when
people get married during the round and merging families
just complicated it too much. -IP
*/
/mob/living/carbon/human/proc/ShowFamilyUI()
	if(!client)
		return
	var/list/drawn = list()
	for(var/image/I in client.images)
		if(I.icon == 'icons/relations.dmi')
			drawn += I
	client.images -= drawn
	if(!family_UI)
		return
	if(spouse_mob)
		//The marker is the spouse's own, so it stays on them whoever they marry.
		if(!spouse_mob.spouse_indicator)
			spouse_mob.spouse_indicator = image('icons/relations.dmi', spouse_mob, "spouse")
			spouse_mob.UpdateFamilyIcons()
		client.images += spouse_mob.spouse_indicator
	//Relatives can be in any house. The spouse is not among them, they have the marker above.
	//Each relative shows the icon for what examine calls them to this person, see RelationIcon.
	var/list/relatives = ReturnRelatives()
	for(var/mob/living/carbon/human/H in relatives)
		client.images += H.RelationIcon(relatives[H])

/*
* The family icon this person shows to someone who sees them as relation, the text from ReturnRelation, so the icon matches examine.
* Bastards and adopted children have their own icons, and in-laws and kin share the in-law icon. Anyone else is related, unless they joined their house as an adopted child.
* Each icon is made once and shared by everyone who sees it.
*/
/mob/living/carbon/human/proc/RelationIcon(relation)
	var/state = (family_datum && family_datum.family[src] == FAMILY_ADOPTED) ? "adopted" : "related"
	if(findtext(relation, "bastard"))
		state = "bastard"
	else if(findtext(relation, "adopted"))
		state = "adopted"
	else if(findtext(relation, " in law") || findtext(relation, "my kin."))
		state = "inlaw"
	LAZYINITLIST(relation_icons)
	if(!relation_icons[state])
		relation_icons[state] = image('icons/relations.dmi', src, state)
		UpdateFamilyIcons()
	return relation_icons[state]

//Every family image on this person: their relation icons and their spouse marker.
/mob/living/carbon/human/proc/FamilyImages()
	. = list(spouse_indicator)
	for(var/state in relation_icons)
		. += relation_icons[state]

//Tells someone which house they belong to by blood, once they are placed.
/mob/living/carbon/human/proc/TellFamily()
	if(family_datum?.housename)
		to_chat(src, span_notice("You are of the [family_datum.housename] household."))

/*
Called from Life when the visible name changes, and when this person's family icons or spouse marker are made.
While their identity is hidden, by a mask or hood, a missing head or disfigurement, nobody sees
their family icons or spouse marker, as examine hides their relations.
*/
/mob/living/carbon/human/proc/UpdateFamilyIcons()
	var/new_alpha = (name == "Unknown" || name == "Unknown Man" || name == "Unknown Woman") ? 0 : 255
	for(var/image/I in FamilyImages())
		I.alpha = new_alpha

//Login wipes client.images, so redraw the family UI afterwards.
/mob/living/carbon/human/Login()
	. = ..()
	ShowFamilyUI()

//Lists the users family. Unsure where to put this other than here.
/mob/living/carbon/human/verb/ReturnFamilyList()
	set name = "List Family"
	set category = "Memory"
	if(spouse_mob)
		to_chat(src, span_info("[spouse_mob.real_name] is the name of your lover."))
	// TODO: graphical family trees
	// TODO: POV family member returns. >Progeny into 'My Daugther'
	//The house by blood, the house by marriage and the spouse's house by blood (the in-laws), each once.
	var/contents = ""
	for(var/datum/heritage/house in list(family_datum, household_datum) | list(spouse_mob?.family_datum))
		contents += house.FormatFamilyList()
	if(!contents)
		to_chat(src, "Your not part of any notable family.")
		return
	var/datum/browser/popup = new(src, "FAMILYDISPLAY", "", 260, 400)
	popup.set_content(contents)
	popup.open()

//Applies UI indicators for family members.
/mob/living/carbon/human/verb/ToggleFamilyUI()
	set name = "Toggle Family UI"
	set category = "Memory"
	if(!family_datum && !household_datum)
		to_chat(src, "Your not part of any notable family.")
	family_UI = !family_UI
	//Turning it on draws the icons, turning it off takes them away.
	ShowFamilyUI()
	to_chat(src, "FamilyUI Toggled [family_UI ? "On" : "Off"]")
