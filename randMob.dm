/***********************************************************************
*				Combat System Demo by Zagreus							*
*		Feel free to use in your world and modify as you need.			*
*			Send questions or comments to Agentdex@sega.net				*
*	Special thanks to: Tom, Deadron, Zilal, Spuzzum, Air Mapster		*
*				And everyone else who helped me on the forums			*
************************************************************************/

//Define all the vars
mob/var
	agility
	attack
	defense
	evade
	exp
	expreq
	expreward
	hit
	clik
	HP
	MAXHP
	level
	oldbattlefield
	oldlocx
	oldlocy
	oldlocz
	onbattlefield
	wealth
	wealthreward
	monrandom


mob
	icon = 'player.dmi'

	HP = 50
	MAXHP = 50
	level = 1
	exp = 0
	expreq = 150
	hit = 75
	evade = 50
	agility = 25
	defense = 15
	attack = 15
	wealth = 100
	oldbattlefield
	onbattlefield




	Saibman
		icon = 'saiba.dmi'
		expreward = 15
		wealthreward = 5
		attack = 7
		defense = 8
		agility = 5
		hit = 65
		evade = 2
		HP = 10
		//This is where the main combat is called from
		Click()
			if(usr.clik == 0)
				maincombat(usr, src)
	redsaibman
		icon = 'saiba.dmi'
		icon_state = "red"
		name = "Red Saibman"
		expreward = 30
		wealthreward = 10
		attack = 9
		defense = 9
		agility = 7
		hit = 65
		evade = 2
		HP = 15
		//This is where the main combat is called from
		Click()
			if(usr.clik == 0)
				maincombat(usr, src)


	bluesaibman
		icon = 'saiba.dmi'
		icon_state = "blue"
		name = "Blue Saibman"
		expreward = 55
		wealthreward = 40
		attack = 10
		defense = 12
		agility = 9
		hit = 70
		evade = 4
		HP = 30
		//This is where the main combat is called from
		Click()
			if(usr.clik == 0)
				maincombat(usr, src)

	soldier
		icon = 'hench.dmi'
		icon_state = "hench2"
		name = "Invader Slug"
		expreward = 80
		wealthreward = 55
		attack = 15
		defense = 13
		agility = 8
		hit = 70
		evade = 4
		HP = 50
		//This is where the main combat is called from
		Click()
			if(usr.clik == 0)
				maincombat(usr, src)
	boss1
		icon = 'mobs.dmi'
		icon_state = "S"
		name = "Saiya-jin Soldier"
		expreward = 200
		race = "BOSS1"
		wealthreward = 1000
		attack = 40
		defense = 25
		agility = 15
		hit = 60
		evade = 4
		HP = 155
		//This is where the main combat is called from
		Click()
			if(usr.clik == 0)
				maincombat(usr, src)

	soldier2
		icon = 'mobs.dmi'
		icon_state = "S2"
		name = "Saiya-jin Invader"
		expreward = 100
		wealthreward = 100
		attack = 25
		defense = 17
		agility = 11
		hit = 65
		evade = 5
		HP = 75
		//This is where the main combat is called from
		Click()
			if(usr.clik == 0)
				maincombat(usr, src)

	soldier3
		icon = 'hench.dmi'
		icon_state = "2"
		name = "Slug Invader"
		expreward = 50
		wealthreward = 75
		attack = 15
		defense = 9
		agility = 10
		hit = 60
		evade = 5
		HP = 63
		//This is where the main combat is called from
		Click()
			if(usr.clik == 0)
				maincombat(usr, src)

//Really basic stat panel
//mob
//	Stat()
//		statpanel("[usr]'s Battle Statistics")
//		stat("Hit Points: [HP]/[MAXHP]")
//		stat("Attack: [attack]")
//		stat("Defense: [defense]")
//		stat("Hit %: [hit]")
//		stat("Evade %: [evade]")
//		stat("Agility: [agility]")
//		stat("Level: [level]")
//		stat("Experience: [exp]/[expreq]")
//		stat("Zenni: [zenni]")
//		return ..()