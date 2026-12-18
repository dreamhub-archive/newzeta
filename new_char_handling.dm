mob/Login()
	CheckBan(src)
	//src.loc=locate(70,82,10)
	src.loc=locate(17,19,10)
	src.move = 1
	src.ko = 0
	src.npp = 0
	usr.npp = 0
	src.blocking = 0
	src.ptime = 0
	src.kiin = 0
	src.grav = 0
	src.combo = 0
	src.angered = 0
	src.oicon = src.icon
	src.powerlevel = src.maxpowerlevel
	src.tech = 0
	src.gainzenni = 0
	src.slap = 0
	src.entime = 0
	src.sight = 0
	src.overlays -= /obj/kame
	src.overlays -= /obj/kame
	src.overlays -= /obj/kame
	src.overlays -= /obj/kame
	src.overlays -= /obj/kame
	src.overlays -= /obj/kame
	src.focused = 0
	src.spar = 0
	src.icon_state = ""
	src.ased = 0
	src.talk = 1
	src.plarper = 1
	src.absorb = 0
	src.flight = 0
	src.tayio = 0
	src.training = 0
	src.density = 1
	src.safe = 0
	src.meditate = 0
	src.medtime = 0
	src.talk = 1
	src.entime = 0
	src.medtime = 0
	src.move = 1
	src:sight = 0
	src << "This game is only to be used as 'Fan Software' it is not a commercial use of copyrighted material, just a game made by DBZ fans to show their support to the show."
	world << "<tt><font color = red>--==<font color = white>[src] has joined this world!<font color = red>==--</tt>"
	//if(client.CheckPassport("14c8ebc67bb6224f"))
	//	subscriber = 1
	//	usr << "<i><font color=yellow><b>You are a subscriber!</font color></b></i>"
	//	if(already == 0||already == null)
	//		src.attack += 100
	//		src.HP += 1000
	//		src.MAXHP += 1000
	//		src.level += 24
	//		src.defense += 100
	//		src.evade += 100
	//		src.agility += 100
	//		src.hit += 100
	//		src.zenni += 1000
	//		src.mod = 1
	//		usr.normalguy = 0
	//		src.normalguy = 0
	//		usr.mod = 1
	//		src.mod = 1
	//		src.verbs += /mob/Admin/verb/Restore
	//		src.verbs += /mob/Admin/verb/Summon
	//		src.verbs += /mob/Admin/verb/Special_Announce
	//		src.verbs += /mob/Admin/verb/Admin_Who
	//		//src.maxpowerlevel += 100000
	//		//src.powerlevel += 100000
	//		//src.contents += new/obj/spiritbomb
	//		//src.contents += new/obj/Kamehameha
	//		//src.contents += new/obj/worldscan
	//		//src.contents += new/obj/uniscan
	//		//src.contents += new/obj/wrap
	//		//src.contents += new/obj/enrage
	//		//src.contents += new/obj/kiabsorb
	//		//src.contents += new/obj/regen
	//		//src.contents += new/obj/uniscan
	//		//src.contents += new/obj/bukujutsu
	//		//src.contents += new/obj/aura
	//		//src.contents += new/obj/Auraz
	//		//src.contents += new/obj/Kaioken
	//		//src.contents += new/obj/focus
	//		//src.contents += new/obj/telepath
	//		//src.contents += new/obj/kienzan
	//		//src.contents += new/obj/it
	//		usr.already = 1
	//	if(already == 1)
	//		usr << "<i><b><font color=yellow>You are a subscriber!</b></font color></i>"




world
	//name = "Dragonball Zeta (Player Server)"
	name = "Dragon Ball Z: Eclipsing Revenge (Version 13)"
	status = "Version 13"
mob/Logout()
	del(src)

client/proc/SaveMob()
	var/firstletter=copytext(src.ckey, 1, 2)
	var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
	var/char_ckey = cKey(src.mob.name)
	F["/[ckey]/[char_ckey]"]<<src.mob

client/proc/LoadMob(char_ckey)
	var/firstletter=copytext(src.ckey, 1, 2)
	var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
	F["/[ckey]/[char_ckey]"]>>src.mob

client/Del()
	if (istype(src.mob, /mob/other/choosing_character))
		return ..()

	src.SaveMob()
	return ..()


mob/other/choosing_character
	Login()
		usr.loc=locate(20,114,3)
		usr.move = 0
		usr.auratwo = 0
		usr << sound('title-song.mid')
		src.npp = 0
		usr.npp = 0
		usr.npc = 0
		usr.npp = 0
		usr.normalguy = 1
		src.normalguy = 1
		sleep(50)
		src << "<font size=1><font color=yellow><b><i>Now Activating DBZ:ER Core...</font>"
		//alert("NOTICE:  This game takes full advantege of BYOND's extensive sound features so be sure you have 'Sound Mixing' enabled in your options menu!")
		//usr.loc=locate(rand(1,150),rand(1,150),10)
		//usr.sight = 1
		spawn()
			src.ChooseCharacter()

	proc
		ChooseCharacter()
			var/list/characters = src.CharacterList()

			var/newCharacterChoice = "===New Character==="
			var/DeleteCharacterChoice = "===Delete Character==="
			var/list/menu = new()
			menu += characters
			menu += newCharacterChoice
			menu += DeleteCharacterChoice

			var/result = input("===Character Creation===", "Eclipsing Revenge") in menu

			if (result == newCharacterChoice)
				src.CreateNewCharacter()
			if (result == DeleteCharacterChoice)
				src.DeleteCharacter()
				src.ChooseCharacter()
			else
				var/success = src.client.LoadMob(result)

				if (success)
					del(src)
				else
					alert("I like cheese..")
					src.ChooseCharacter()

		CharacterList()
			var/firstletter=copytext(src.ckey, 1, 2)
			var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
			F.cd = "/[ckey]"
			var/list/characters = F.dir
			return characters

	proc/DeleteCharacter()

		var/firstletter=copytext(src.ckey, 1, 2)
		var/savefile/F = new("players/[firstletter]/[src.ckey].sav")

		F.cd = "/[ckey]"
		var/list/characters = F.dir

		var/CancelCharacterDeletion = "Decline"
		var/list/menu = new()
		menu += characters
		menu += CancelCharacterDeletion

		var/result = input("===Delete character===", "Character Creation") in menu

		if (result)
			F.cd = "/[ckey]"
			F.dir.Remove(result)
		if (result == CancelCharacterDeletion)
			src.ChooseCharacter()
		else
			src.ChooseCharacter()

mob/other/choosing_character/proc/CreateNewCharacter()

	var/prompt_title = "Character Creation"
	var/help_text = "What is your name?  (NOTE:  Use a captial letter for the first letter or your name will turn out with 'the' in front of it...))"
	var/default_value = ""
	var/char_name = input(src, help_text, prompt_title, default_value) as null|text

	if (!char_name)
		src.ChooseCharacter()
		return

	var/ckey_name = ckey(char_name)
	var/list/characters = CharacterList()
	if (characters.Find(ckey_name))
		alert("Cannot use the same name over again!")
		src.CreateNewCharacter()
		return

	help_text = "What race do you wish to be?"
	var/list/races = list("Human", "Saiya-jin", "Halfbreed", "Namek", "Biological Android","Android", "Icer", "Majin", "Demon Lord")
	default_value = "Human"
	var/char_race = input(src, help_text, prompt_title, default_value) in races
	var/mob/new_mob
	switch(char_race)
		if("Human")
			new_mob = new /mob/characters/humanjin()
			new_mob.move = 1
			new_mob.focused = 0
			new_mob.powerlevel = 5
			new_mob.dead = 0
			new_mob.maxpowerlevel = 5
			new_mob.strength = 1
			new_mob.rage = 0
			new_mob.kaioken = 0
			new_mob.rage = 0
			new_mob.stamina = 100
			new_mob.maxstamina = 100
			new_mob.mother = "Unknown"
			new_mob.father = "Unknown"
			new_mob.zenni = 500
			new_mob.faceicon = 'default.dmi'
			new_mob.will = 0
			new_mob.honor = 0
			new_mob.gonessj = 0
			new_mob.state = "Normal"
			new_mob.purity = 0
			new_mob.talk = 1
			new_mob.kitech = "None"
			new_mob.auratech = "None"
			new_mob.kitechlearn = 0
			new_mob.auratechlearn = 0
			new_mob.focustechlearn = 0
			new_mob.kicolor = "None"
			new_mob.focus = "None"
			new_mob.style = 'style-calming.dmi'
			new_mob.stylename = "Calming"
			new_mob.flightlearn = 0
			new_mob.race = "Human"
			new_mob.title = ""

			switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Goku","Vegeta","Bald"))

				if("Bald")
					new_mob.hair = "bald"

				if("Short")
					new_mob.hair = "short"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_black_short.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover




				if("Spikey")
					new_mob.hair = "spikey"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_black_spikey.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover


				if("Long")
					new_mob.hair = "long"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_black_long.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover

				if("Vegeta")
					new_mob.hair = "vegeta"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_vegeta.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover

				if("Goku")
					new_mob.hair = "goku"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_goku.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover

			switch(input("What tint of skin color do you want?", "Character Creation", text) in list ("White (Pale)", "Tan", "Dark Brown","Olive"))
				if("White (Pale)")
					new_mob.icon = 'male-white.dmi'
				if("Tan")
					new_mob.icon = 'male.dmi'
				if("Dark Brown")
					new_mob.icon = 'male-black.dmi'
				if("Olive")
					new_mob.icon = 'male-olive.dmi'

		if("Saiya-jin")
			new_mob = new /mob/characters/saiyajin()
			new_mob.move = 1
			new_mob.focused = 0
			new_mob.powerlevel = 5
			new_mob.maxpowerlevel = 5
			new_mob.strength = 1
			new_mob.dead = 0
			new_mob.rage = 0
			new_mob.rage = 0
			new_mob.faceicon = 'default.dmi'
			new_mob.gonessj = 0
			new_mob.stamina = 100
			new_mob.maxstamina = 100
			new_mob.zenni = 500
			new_mob.will = 0
			new_mob.honor = 0
			new_mob.gonessj = 0
			new_mob.state = "Normal"
			new_mob.purity = 0
			new_mob.kitech = "None"
			new_mob.auratech = "None"
			new_mob.kitechlearn = 0
			new_mob.auratechlearn = 0
			new_mob.kaioken = 0
			new_mob.maxstamina = 100
			new_mob.mother = "Unknown"
			new_mob.father = "Unknown"
			new_mob.focustechlearn = 0
			new_mob.kicolor = "None"
			new_mob.focus = "None"
			new_mob.style = 'style-calming.dmi'
			new_mob.stylename = "Calming"
			new_mob.flightlearn = 0
			new_mob.race = "Saiya-jin"
			new_mob.overlays += /obj/tail
			new_mob.title = ""
			new_mob.talk = 1

			switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Goku","Vegeta","Bald"))

				if("Bald")
					new_mob.hair = "Bald"

				if("Short")
					new_mob.hair = "short"
					var/hairover = 'hair_black_short.dmi'
					new_mob.overlays += hairover

				if("Spikey")
					new_mob.hair = "spikey"
					var/hairover = 'hair_black_spikey.dmi'
					new_mob.overlays += hairover


				if("Long")
					new_mob.hair = "Long"
					var/hairover = 'hair_black_long.dmi'
					new_mob.overlays += hairover
				if("Goku")
					new_mob.hair = "goku"
					var/hairover = 'hair_goku.dmi'
					new_mob.overlays += hairover
				if("Vegeta")
					new_mob.hair = "vegeta"
					var/hairover = 'hair_vegeta.dmi'
					new_mob.overlays += hairover


			switch(input("What tint of skin color do you want?", "Character Creation", text) in list ("White (Pale)", "Tan", "Dark Brown"))
				if("White (Pale)")
					new_mob.icon = 'male-white.dmi'
				if("Tan")
					new_mob.icon = 'male.dmi'
				if("Dark Brown")
					new_mob.icon = 'male-black.dmi'



		if("Halfbreed")
			new_mob = new /mob/characters/halfieh()
			new_mob.move = 1
			new_mob.focused = 0
			new_mob.powerlevel = 5
			new_mob.maxpowerlevel = 5
			new_mob.strength = 1
			new_mob.rage = 0
			new_mob.rage = 0
			new_mob.faceicon = 'default.dmi'
			new_mob.stamina = 100
			new_mob.maxstamina = 100
			new_mob.zenni = 500
			new_mob.gonessj = 0
			new_mob.will = 0
			new_mob.honor = 0
			new_mob.state = "Normal"
			new_mob.gonessj = 0
			new_mob.purity = 0
			new_mob.dead = 0
			new_mob.kitech = "None"
			new_mob.auratech = "None"
			new_mob.kitechlearn = 0
			new_mob.maxstamina = 100
			new_mob.mother = "Unknown"
			new_mob.father = "Unknown"
			new_mob.kaioken = 0
			new_mob.auratechlearn = 0
			new_mob.focustechlearn = 0
			new_mob.kicolor = "None"
			new_mob.focus = "None"
			new_mob.style = 'style-calming.dmi'
			new_mob.stylename = "Calming"
			new_mob.flightlearn = 0
			new_mob.race = "Halfbreed"
			new_mob.title = ""
			new_mob.talk = 1
			switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Goku","Vegeta","Bald"))

				if("Bald")
					new_mob.hair = "Bald"

				if("Short")
					new_mob.hair = "short"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_black_short.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover




				if("Spikey")
					new_mob.hair = "spikey"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_black_spikey.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover


				if("Long")
					new_mob.hair = "long"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_black_long.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover

				if("Vegeta")
					new_mob.hair = "vegeta"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_vegeta.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover

				if("Goku")
					new_mob.hair = "goku"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_goku.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover

			switch(input("What tint of skin color do you want?", "Character Creation", text) in list ("White (Pale)", "Tan", "Dark Brown","Olive"))
				if("White (Pale)")
					new_mob.icon = 'male-white.dmi'
				if("Tan")
					new_mob.icon = 'male.dmi'
				if("Dark Brown")
					new_mob.icon = 'male-black.dmi'
				if("Olive")
					new_mob.icon = 'male-olive.dmi'

		if("Majin")

			new_mob = new /mob/characters/majin()
			new_mob.hair = "Bald"
			new_mob.move = 1
			new_mob.focused = 0
			new_mob.powerlevel = 3000
			new_mob.maxpowerlevel = 3000
			new_mob.strength = 1
			new_mob.rage = 0
			new_mob.rage = 0
			new_mob.maxstamina = 100
			new_mob.mother = "Unknown"
			new_mob.father = "Unknown"
			new_mob.stamina = 100
			new_mob.maxstamina = 100
			new_mob.state = "Normal"
			//new_mob.contents += new /obj/fatwrap
			new_mob.kaioken = 0
			new_mob.zenni = 500
			new_mob.will = 0
			new_mob.honor = 0
			new_mob.purity = 0
			new_mob.faceicon = 'default.dmi'
			new_mob.kitech = "None"
			new_mob.auratech = "None"
			new_mob.kitechlearn = 0
			new_mob.dead = 0
			new_mob.auratechlearn = 0
			new_mob.focustechlearn = 0
			new_mob.kicolor = "None"
			new_mob.focus = "None"
			new_mob.style = 'style-calming.dmi'
			new_mob.stylename = "Calming"
			new_mob.flightlearn = 0
			new_mob.title = ""
			new_mob.race = "Majin"
			new_mob.icon = 'buu.dmi'
			new_mob.talk = 1

		if("Demon Lord")

			new_mob = new /mob/characters/demon()
			new_mob.hair = "Bald"
			new_mob.move = 1
			new_mob.focused = 0
			new_mob.powerlevel = 5000
			new_mob.maxpowerlevel = 5000
			new_mob.strength = 1
			new_mob.rage = 0
			new_mob.rage = 0
			new_mob.maxstamina = 100
			new_mob.mother = "Unknown"
			new_mob.father = "Unknown"
			new_mob.stamina = 100
			new_mob.maxstamina = 100
			new_mob.state = "Normal"
			new_mob.kaioken = 0
			new_mob.zenni = 500
			new_mob.will = 0
			new_mob.honor = 0
			new_mob.purity = 0
			new_mob.faceicon = 'default.dmi'
			new_mob.kitech = "None"
			new_mob.auratech = "None"
			new_mob.kitechlearn = 0
			new_mob.dead = 0
			new_mob.auratechlearn = 0
			new_mob.focustechlearn = 0
			new_mob.kicolor = "None"
			new_mob.focus = "None"
			new_mob.style = 'style-calming.dmi'
			new_mob.stylename = "Calming"
			new_mob.flightlearn = 0
			new_mob.title = ""
			new_mob.race = "Demon"
			new_mob.icon = 'janemba.dmi'
			new_mob.talk = 1


		if("Namek")

			new_mob = new /mob/characters/namekjin()
			new_mob.hair = "Bald"
			new_mob.move = 1
			new_mob.focused = 0
			new_mob.powerlevel = 5
			new_mob.maxpowerlevel = 5
			new_mob.strength = 1
			new_mob.rage = 0
			new_mob.rage = 0
			new_mob.maxstamina = 100
			new_mob.mother = "Unknown"
			new_mob.father = "Unknown"
			new_mob.stamina = 100
			new_mob.maxstamina = 100
			new_mob.state = "Normal"
			new_mob.kaioken = 0
			new_mob.zenni = 500
			new_mob.will = 0
			new_mob.honor = 0
			new_mob.purity = 0
			new_mob.faceicon = 'default.dmi'
			new_mob.kitech = "None"
			new_mob.auratech = "None"
			new_mob.kitechlearn = 0
			new_mob.dead = 0
			new_mob.auratechlearn = 0
			new_mob.focustechlearn = 0
			new_mob.kicolor = "None"
			new_mob.focus = "None"
			new_mob.style = 'style-calming.dmi'
			new_mob.stylename = "Calming"
			new_mob.flightlearn = 0
			new_mob.title = ""
			new_mob.race = "Namek"
			new_mob.icon = 'namek.dmi'
			new_mob.talk = 1
			switch(input("What tint of skin color do you want?", "Character Creation", text) in list ("Green", "Dark Green"))
				if("Green")
					new_mob.icon = 'namek.dmi'
				if("Dark Green")
					new_mob.icon = 'namek-dark.dmi'

		if("Biological Android")
			new_mob = new /mob/characters/bioandroidthree()
			new_mob.move = 1
			new_mob.focused = 0
			new_mob.powerlevel = 1000
			new_mob.maxpowerlevel = 1000
			new_mob.strength = 1
			new_mob.mother = "None"
			new_mob.father = "None"
			new_mob.rage = 0
			new_mob.kaioken = 0
			new_mob.rage = 0
			new_mob.stamina = 100
			new_mob.state = "Normal"
			new_mob.maxstamina = 100
			new_mob.faceicon = 'default.dmi'
			new_mob.zenni = 500
			new_mob.will = 0
			new_mob.dead = 0
			new_mob.honor = 0
			new_mob.purity = 0
			new_mob.kitech = "None"
			new_mob.auratech = "None"
			new_mob.kitechlearn = 0
			new_mob.auratechlearn = 0
			new_mob.focustechlearn = 0
			new_mob.kicolor = "None"
			new_mob.focus = "None"
			new_mob.style = 'style-calming.dmi'
			new_mob.stylename = "Calming"
			new_mob.flightlearn = 0
			//new_mob.contents += new /obj/regen
			new_mob.title = ""
			new_mob.race = "Biological Android"
			new_mob.talk = 1




		if("Android")

			new_mob = new /mob/characters/android()
			new_mob.move = 1
			new_mob.focused = 0
			new_mob.powerlevel = 1000
			new_mob.maxpowerlevel = 1000
			new_mob.strength = 1
			new_mob.rage = 0
			new_mob.rage = 0
			new_mob.faceicon = 'default.dmi'
			new_mob.stamina = 100
			new_mob.maxstamina = 100
			new_mob.zenni = 500
			new_mob.will = 0
			new_mob.dead = 0
			new_mob.state = "Normal"
			new_mob.kaioken = 0
			new_mob.mother = "None"
			new_mob.father = "None"
			new_mob.honor = 0
			new_mob.purity = 0
			new_mob.kitech = "None"
			new_mob.auratech = "None"
			new_mob.kitechlearn = 0
			new_mob.auratechlearn = 0
			new_mob.focustechlearn = 0
			new_mob.kicolor = "None"
			new_mob.focus = "None"
			new_mob.style = 'style-calming.dmi'
			new_mob.stylename = "Calming"
			new_mob.flightlearn = 0
			new_mob.title = ""
			new_mob.icon = 'bioandroid-two.dmi'
			new_mob.race = "Android"
			new_mob.talk = 1
			switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Bald"))
				if("Bald")
					new_mob.hair = "Bald"

				if("Short")
					new_mob.hair = "Short"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_black_short.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover



				if("Spikey")
					new_mob.hair = "spikey"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_black_spikey.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover

				if("Long")
					new_mob.hair = "long"
					var/hairred = input("How much red do you want to put into your hair?") as num
					var/hairblue = input("How much blue do you want to put into your hair?") as num
					var/hairgreen = input("How much green do you want to put into your hair?") as num
					var/hairover = 'hair_black_long.dmi'
					hairover += rgb(hairred,hairgreen,hairblue)
					new_mob.rhair = hairred
					new_mob.ghair = hairgreen
					new_mob.bhair = hairblue
					new_mob.overlays += hairover
			switch(input("Do you want to customize your skin color?", "Character Creation", text) in list ("Yes", "No"))
				if("Yes")
					var/red = input("How much red (out of the RGB) do you want to put in your skin?| (0,0,0) = Black | (255,255,255) = White. |") as num|null
					new_mob.icon += rgb((red),0,0)
					var/blue = input("How much blue (out of the RGB) do you want to put in your skin?| (0,0,0) = Black | (255,255,255) = White. |") as num|null
					new_mob.icon += rgb(0,(blue),0)
					var/green = input("How much green (out of the RGB) do you want to put in your skin?| (0,0,0) = Black | (255,255,255) = White. |") as num|null
					new_mob.icon += rgb(0,0,(green))
				if("No")
					..()

		if("Icer")
			new_mob = new /mob/characters/changling()
			new_mob.move = 1
			new_mob.focused = 0
			new_mob.powerlevel = 5
			new_mob.dead = 0
			new_mob.maxpowerlevel = 5
			new_mob.strength = 1
			new_mob.rage = 0
			new_mob.kaioken = 0
			new_mob.rage = 0
			new_mob.stamina = 100
			new_mob.maxstamina = 100
			new_mob.mother = "Unknown"
			new_mob.father = "Unknown"
			new_mob.zenni = 500
			new_mob.faceicon = 'default.dmi'
			new_mob.will = 0
			new_mob.honor = 0
			new_mob.gonessj = 0
			new_mob.state = "Normal"
			new_mob.purity = 0
			new_mob.talk = 1
			new_mob.kitech = "None"
			new_mob.auratech = "None"
			new_mob.kitechlearn = 0
			new_mob.auratechlearn = 0
			new_mob.focustechlearn = 0
			new_mob.kicolor = "None"
			new_mob.focus = "None"
			new_mob.style = 'style-calming.dmi'
			new_mob.stylename = "Calming"
			new_mob.flightlearn = 0
			new_mob.race = "Icer"
			new_mob.title = ""


	switch(input("Do you want a title?","Character Creation",text) in list ("Yes","No"))
		if("Yes")
			var/amount = input("What do you want your title to be? (You may use HTML, but please end it with </font>).") as text|null
			new_mob.title = amount
		if("No")
			..()

	switch(input("Do you want a face icon?", "Face Icon",text) in list("Yes","No"))
		if("Yes")
			var/class = input("What kind of face icon?","Icon Choose") in list("Icon","Preset Icon","Cancel")
			switch(class)
				if("Icon")
					var/econ = input("Pick icon:","Icon") as icon
					new_mob.faceicon = econ
				if("Preset Icon")
					switch(input("What icon do you want to use?", "Icon Choose") in list ("Goku","Gohan","Vegeta","Trunks","Goten","Kami","Dende","Turles","Vegeta2","Frieza","SSJ Brolli","Perfect Cell","Fat Buu","Krillin","Yamcha","Nappa","Dabura"))
						if("Goku")
							new_mob.faceicon = 'goku.bmp'
						if("Vegeta")
							new_mob.faceicon = 'vegeta.bmp'
						if("Gohan")
							new_mob.faceicon = 'gohan.bmp'
						if("Trunks")
							new_mob.faceicon = 'trunks.bmp'
						if("Dende")
							new_mob.faceicon = 'dende.bmp'
						if("Goten")
							new_mob.faceicon = 'goten.bmp'
						if("Kami")
							new_mob.faceicon = 'kame.bmp'
						if("Raditz")
							new_mob.faceicon = 'raditz.bmp'
						if("Turles")
							new_mob.faceicon = 'turles.bmp'
						if("Vegeta2")
							new_mob.faceicon = 'vegeta2.bmp'
						if("Frieza")
							new_mob.faceicon = 'icer.bmp'
						if("SSJ Brolli")
							new_mob.faceicon = 'ssjbroli.bmp'
						if("Perfect Cell")
							new_mob.faceicon = 'cell.bmp'
						if("Fat Buu")
							new_mob.faceicon = 'fatmajin.bmp'
						if("Krillin")
							new_mob.faceicon = 'kurrin.bmp'
						if("Yamcha")
							new_mob.faceicon = 'yamcha.bmp'
						if("Nappa")
							new_mob.faceicon = 'nappa.bmp'
						if("Dabura")
							new_mob.faceicon = 'dabura.bmp'


	//new_mob.random = rand(1,75)
	//if(new_mob.random == 75)
		//switch(input("You have been born a Buu Demon. Do you wish to keep this? Or continue old character?",text) in list ("Make Buu Demon","Keep Old Character"))
			//if("Make Buu Demon")
				//new_mob.move = 1
				//new_mob.focused = 0
				//new_mob.overlays = 0
				//new_mob.powerlevel = 5
				//new_mob.maxpowerlevel = 5
				//new_mob.strength = 1
				//new_mob.rage = 0
				//new_mob.rage = 0
				//new_mob.stamina = 100
				//new_mob.maxstamina = 100
				//new_mob.state = ")v(ajin"
				//new_mob.kaioken = 0
				//new_mob.zenni = 3000
				//new_mob.will = 0
				//new_mob.honor = 0
				//new_mob.purity = 0
				//new_mob.faceicon = 'default.dmi'
				//new_mob.kitech = "None"
				//new_mob.auratech = "None"
				//new_mob.kitechlearn = 0
				//new_mob.dead = 0
				//new_mob.auratechlearn = 0
				//new_mob.focustechlearn = 0
				//new_mob.kicolor = "None"
				//new_mob.focus = "None"
				//new_mob.style = 'style-calming.dmi'
				//new_mob.stylename = "Calming"
				//new_mob.flightlearn = 0
				//new_mob.title = ""
				//new_mob.race = "Buu Demon"
				//new_mob.icon = 'buu.dmi'
				//new_mob.maxpowerlevel += rand(1,15000)
				//new_mob.contents += new /obj/wrap
				//new_mob.contents += new /obj/regen
				//new_mob.contents += new /obj/uniscan
				//new_mob.contents += new /obj/kiabsorb
				//new_mob.contents += new /obj/Kaioken
	//else
		//..()

	new_mob.oicon = new_mob.icon
	new_mob.npp = 0
	new_mob.name = char_name

	src.client.mob = new_mob
	var/turf/first_location = locate(17,19,10)
	new_mob.loc = first_location
	del(src)

mob
	Login()
		..()
		if (!istype(src, /mob/other/choosing_character))
			sample_report()

	Write(savefile/F)
		..()

		F["last_x"] << x
		F["last_y"] << y
		F["last_z"] << z

	Read(savefile/F)
		..()

		var/last_x
		var/last_y
		var/last_z
		F["last_x"] >> last_x
		F["last_y"] >> last_y
		F["last_z"] >> last_z
		usr.inabattle = 0
		usr.recalloff = 0
		usr.clik = 0
		loc = locate(last_x, last_y, last_z)

	proc
		sample_report()
			src << "<b><font size = 1><font color = silver><center>'Zeta' code was created by Dracon  (GFX, login system, P2P battle system, communication verbs, player mob system, hair system by Dracon).  'Majins and Mystics' was created by Kujila."
			src << "<b>Eclipsing Revenge is derived from MM code..."
			src << browse("<body bgcolor=black><font color=yellow><center><b><hr><hr>VERSION ALPHA 13</b><br><i><hr><hr><hr>ENJOY")
