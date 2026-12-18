mob/Login()
	src.loc=locate(77,77,1)
	src.move = 1
	src.ko = 0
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
	src.spar = 0
	src.icon_state = ""
	src.ased = 0
	src.absorb = 0
	src.flight = 0
	src.talk = 1
	src.training = 0
	src.density = 1
	src.safe = 0
	src.meditate = 0
	src << "Note: Dragonball Zeta is in no way connected with FUNimation or Dragonball. This is only a fan game, devoted towards a game. Dragon Ball, Dragon Ball Z, and Dragon Ball GT are copyrighted and productions of Akira Toriyama, Bird Studio, Pioneer Anime, Weekly Shonen Jump, and Toei Animation."
	world << "<tt><font color = green>{{**<font color = white>[src] has logged in!<font color = green>**}}</tt>"
	if(usr.race == "Android"||usr.race == "Biological Android")
		usr.loc=locate(56,111,3)








world
	name = "Dragonball Zeta"

mob/Logout()
	del(src)

client/proc/SaveMob()
	var/savefile/F = new("players.sav")
	var/char_ckey = cKey(src.mob.name)
	F["/[ckey]/[char_ckey]"] << src.mob


client/proc/LoadMob(char_ckey)
	var/mob/new_mob
	var/savefile/F = new("players.sav")
	F["/[ckey]/[char_ckey]"] >> new_mob
	if (!new_mob)
		return 0
	else
		src.mob = new_mob
	return 1

client/Del()
	if (istype(src.mob, /mob/other/choosing_character))
		return ..()

	src.SaveMob()
	return ..()


mob/other/choosing_character
	Login()
		usr.loc=locate(10,10,10)
		usr.move = 0
		spawn()
			src.ChooseCharacter()

	proc
		ChooseCharacter()
			var/list/characters = src.CharacterList()

			var/newCharacterChoice = "New Character"
			var/DeleteCharacterChoice = "Delete Character"
			var/list/menu = new()
			menu += characters
			menu += newCharacterChoice
			menu += DeleteCharacterChoice

			var/result = input("Character Creation", "Dragonball Zeta") in menu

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
			var/savefile/F = new("players.sav")
			F.cd = "/[ckey]"
			var/list/characters = F.dir
			return characters

		proc/DeleteCharacter()
			var/savefile/F = new("players.sav")

			F.cd = "/[ckey]"
			var/list/characters = F.dir

			var/CancelCharacterDeletion = "Decline"
			var/list/menu = new()
			menu += characters
			menu += CancelCharacterDeletion

			var/result = input("Delete character", "Character Creation") in menu

			if (result)
				F.cd = "/[ckey]"
				F.dir.Remove(result)
			if (result == CancelCharacterDeletion)
				src.ChooseCharacter()
			else
				src.ChooseCharacter()

mob/other/choosing_character/proc/CreateNewCharacter()

	var/prompt_title = "Character Creation"
	var/help_text = "What is your name? (Remember, it must be RP based. Dont make names like: Ilikechicken124 or ChibiFatBoySlim. Name him/her as if he/she was in real life.) If your name is something like SSJ5 Majin Goku, you will be booted/deleted/banned on sight. Please use capitals letters infront of your name, or else it'll put a 'The' infront of your name. REMEMBER: Please use appropriate, RP names."
	var/default_value = ""
	var/char_name = input(src, help_text, prompt_title, default_value) as null|text

	if (!char_name)
		src.ChooseCharacter()
		return

	var/ckey_name = ckey(char_name)
	var/list/characters = CharacterList()
	if (characters.Find(ckey_name))
		alert("Nope, dont be a faka...")
		src.CreateNewCharacter()
		return

	alert("By pressing 'Ok', you agree to respect Dracon the creator, and also not to steal any coding/icons of this game. This game is copyrighted under a court of law. If you shall steal anything from this game, you shall be fined.")
	help_text = "What race do you wish to be?"
	var/list/races = list("Earth-sei-jin", "Saiya-jin", "Halfbreed", "Namek-sei-jin", "Biological Android","Android", "Changling")
	default_value = "Human"
	var/char_race = input(src, help_text, prompt_title, default_value) in races
	var/mob/new_mob
	switch(char_race)
		if("Earth-sei-jin")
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
			new_mob.zenni = 3000
			new_mob.faceicon = 'default.dmi'
			new_mob.will = 0
			new_mob.honor = 0
			new_mob.gonessj = 0
			new_mob.state = "Normal"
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
			new_mob.race = "Earth-sei-jin"
			new_mob.title = ""
			switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Bald"))
				if("Bald")
					switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
						if("None")
							..()
						if("Goatee")
							new_mob.overlays += 'black_goatee.dmi'
							..()
						if("Goat")
							new_mob.overlays += 'black_goat.dmi'
							..()
						if("Mustache")
							new_mob.overlays += 'black_mustache.dmi'
							..()

				if("Short")
					new_mob.hair = "Short"
					switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
						if("Black")
							new_mob.overlays += 'hair_black_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()
						if("Brown")
							new_mob.overlays += 'hair_brown_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'brown_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'brown_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'brown_mustache.dmi'
									..()
						if("Red")
							new_mob.overlays += 'hair_red_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'red_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'red_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'red_mustache.dmi'
									..()
						if("Blue")
							new_mob.overlays += 'hair_blue_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'blue_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'blue_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'blue_mustache.dmi'
									..()
						if("Green")
							new_mob.overlays += 'hair_green_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'green_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'green_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'green_mustache.dmi'
									..()




				if("Spikey")
					new_mob.hair = "Spikey"
					switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
						if("Black")
							new_mob.overlays += 'hair_black_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()
						if("Brown")
							new_mob.overlays += 'hair_brown_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'brown_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'brown_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'brown_mustache.dmi'
									..()
						if("Red")
							new_mob.overlays += 'hair_red_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'red_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'red_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'red_mustache.dmi'
									..()
						if("Blue")
							new_mob.overlays += 'hair_blue_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'blue_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'blue_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'blue_mustache.dmi'
									..()
						if("Green")
							new_mob.overlays += 'hair_green_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'green_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'green_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'green_mustache.dmi'
									..()



				if("Long")
					new_mob.hair = "long"
					switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
						if("Black")
							new_mob.overlays += 'hair_black_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()
						if("Brown")
							new_mob.overlays += 'hair_brown_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'brown_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'brown_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'brown_mustache.dmi'
									..()
						if("Red")
							new_mob.overlays += 'hair_red_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'red_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'red_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'red_mustache.dmi'
									..()
						if("Blue")
							new_mob.overlays += 'hair_blue_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'blue_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'blue_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'blue_mustache.dmi'
									..()
						if("Green")
							new_mob.overlays += 'hair_green_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'green_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'green_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'green_mustache.dmi'
									..()

			switch(input("What tint of skin color do you want?", "Character Creation", text) in list ("White (Pale)", "Tan", "Dark Brown"))
				if("White (Pale)")
					new_mob.icon = 'male-white.dmi'
				if("Tan")
					new_mob.icon = 'male.dmi'
				if("Dark Brown")
					new_mob.icon = 'male-black.dmi'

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
			new_mob.zenni = 3000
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
			switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Split","Bald"))
				if("Bald")
					switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
						if("None")
							..()
						if("Goatee")
							new_mob.overlays += /obj/hair/goateeblack
							..()
						if("Goat")
							new_mob.overlays += /obj/hair/goatblack
							..()
						if("Mustache")
							new_mob.overlays += /obj/hair/mustacheblack
							..()
				if("Spikey")
					new_mob.overlays += /obj/hair/spikeyblack
					new_mob.hair = "Spikey"
					switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
						if("None")
							..()
						if("Goatee")
							new_mob.overlays += /obj/hair/goateeblack
							..()
						if("Goat")
							new_mob.overlays += /obj/hair/goatblack
							..()
						if("Mustache")
							new_mob.overlays += /obj/hair/mustacheblack
							..()
				if("Short")
					new_mob.overlays += /obj/hair/shortblack
					new_mob.hair = "Short"
					switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
						if("None")
							..()
						if("Goatee")
							new_mob.overlays += /obj/hair/goateeblack
							..()
						if("Goat")
							new_mob.overlays += /obj/hair/goatblack
							..()
						if("Mustache")
							new_mob.overlays += /obj/hair/mustacheblack
							..()
				if("Long")
					new_mob.overlays += /obj/hair/longblack
					new_mob.hair = "Long"
					switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
						if("None")
							..()
						if("Goatee")
							new_mob.overlays += /obj/hair/goateeblack
							..()
						if("Goat")
							new_mob.overlays += /obj/hair/goatblack
							..()
						if("Mustache")
							new_mob.overlays += /obj/hair/mustacheblack
							..()
				if("Split")
					new_mob.overlays += /obj/hair/splitblack
					new_mob.hair = "Split"
					switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
						if("None")
							..()
						if("Goatee")
							new_mob.overlays += /obj/hair/goateeblack
							..()
						if("Goat")
							new_mob.overlays += /obj/hair/goatblack
							..()
						if("Mustache")
							new_mob.overlays += /obj/hair/mustacheblack
							..()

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
			new_mob.zenni = 3000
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
			new_mob.race = "Saiya-jin"
			new_mob.title = ""
			switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Bald"))
				if("Bald")
					switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
						if("None")
							..()
						if("Goatee")
							new_mob.overlays += 'black_goatee.dmi'
							..()
						if("Goat")
							new_mob.overlays += 'black_goat.dmi'
							..()
						if("Mustache")
							new_mob.overlays += 'black_mustache.dmi'
							..()

				if("Short")
					new_mob.hair = "Short"
					switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
						if("Black")
							new_mob.overlays += 'hair_black_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()
						if("Brown")
							new_mob.overlays += 'hair_brown_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'brown_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'brown_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'brown_mustache.dmi'
									..()
						if("Red")
							new_mob.overlays += 'hair_red_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'red_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'red_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'red_mustache.dmi'
									..()
						if("Blue")
							new_mob.overlays += 'hair_blue_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'blue_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'blue_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'blue_mustache.dmi'
									..()
						if("Green")
							new_mob.overlays += 'hair_green_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'green_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'green_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'green_mustache.dmi'
									..()




				if("Spikey")
					new_mob.hair = "Spikey"
					switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
						if("Black")
							new_mob.overlays += 'hair_black_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()
						if("Brown")
							new_mob.overlays += 'hair_brown_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'brown_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'brown_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'brown_mustache.dmi'
									..()
						if("Red")
							new_mob.overlays += 'hair_red_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'red_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'red_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'red_mustache.dmi'
									..()
						if("Blue")
							new_mob.overlays += 'hair_blue_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'blue_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'blue_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'blue_mustache.dmi'
									..()
						if("Green")
							new_mob.overlays += 'hair_green_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'green_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'green_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'green_mustache.dmi'
									..()



				if("Long")
					new_mob.hair = "long"
					switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
						if("Black")
							new_mob.overlays += 'hair_black_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()
						if("Brown")
							new_mob.overlays += 'hair_brown_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'brown_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'brown_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'brown_mustache.dmi'
									..()
						if("Red")
							new_mob.overlays += 'hair_red_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'red_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'red_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'red_mustache.dmi'
									..()
						if("Blue")
							new_mob.overlays += 'hair_blue_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'blue_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'blue_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'blue_mustache.dmi'
									..()
						if("Green")
							new_mob.overlays += 'hair_green_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'green_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'green_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'green_mustache.dmi'
									..()

			switch(input("What tint of skin color do you want?", "Character Creation", text) in list ("White (Pale)", "Tan", "Dark Brown"))
				if("White (Pale)")
					new_mob.icon = 'male-white.dmi'
				if("Tan")
					new_mob.icon = 'male.dmi'
				if("Dark Brown")
					new_mob.icon = 'male-black.dmi'


		if("Namek-sei-jin")
			new_mob = new /mob/characters/namekjin()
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
			new_mob.zenni = 3000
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
			new_mob.race = "Namek-jin"

		if("Biological Android")
			switch(input("What type?", "Bioandroid", text) in list ("Type 001 (Human)","Type A001 (Human w/ different skin colors)","Type 002 (Blue Dragon)"))
				if("Type 001 (Human)")
					usr.icon = 'male.dmi'
					new_mob = new /mob/characters/bioandroidone()
					new_mob.move = 1
					new_mob.focused = 0
					new_mob.powerlevel = 1000
					new_mob.maxpowerlevel = 1000
					new_mob.strength = 1
					new_mob.rage = 0
					new_mob.rage = 0
					new_mob.stamina = 100
					new_mob.maxstamina = 100
					new_mob.zenni = 3000
					new_mob.faceicon = 'default.dmi'
					new_mob.state = "Normal"
					new_mob.will = 0
					new_mob.dead = 0
					new_mob.honor = 0
					new_mob.purity = 0
					new_mob.kaioken = 0
					new_mob.maxstamina = 100
					new_mob.mother = "None"
					new_mob.father = "None"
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
					new_mob.race = "Biological Android"
					switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Bald"))
						if("Bald")
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()

						if("Short")
							new_mob.hair = "Short"
							switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
								if("Black")
									new_mob.overlays += 'hair_black_short.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'black_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'black_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'black_mustache.dmi'
											..()
								if("Brown")
									new_mob.overlays += 'hair_brown_short.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'brown_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'brown_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'brown_mustache.dmi'
											..()
								if("Red")
									new_mob.overlays += 'hair_red_short.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'red_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'red_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'red_mustache.dmi'
											..()
								if("Blue")
									new_mob.overlays += 'hair_blue_short.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'blue_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'blue_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'blue_mustache.dmi'
											..()
								if("Green")
									new_mob.overlays += 'hair_green_short.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'green_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'green_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'green_mustache.dmi'
											..()




						if("Spikey")
							new_mob.hair = "Spikey"
							switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
								if("Black")
									new_mob.overlays += 'hair_black_spikey.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'black_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'black_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'black_mustache.dmi'
											..()
								if("Brown")
									new_mob.overlays += 'hair_brown_spikey.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'brown_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'brown_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'brown_mustache.dmi'
											..()
								if("Red")
									new_mob.overlays += 'hair_red_spikey.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'red_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'red_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'red_mustache.dmi'
											..()
								if("Blue")
									new_mob.overlays += 'hair_blue_spikey.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'blue_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'blue_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'blue_mustache.dmi'
											..()
								if("Green")
									new_mob.overlays += 'hair_green_spikey.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'green_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'green_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'green_mustache.dmi'
											..()



						if("Long")
							new_mob.hair = "long"
							switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
								if("Black")
									new_mob.overlays += 'hair_black_long.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'black_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'black_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'black_mustache.dmi'
											..()
								if("Brown")
									new_mob.overlays += 'hair_brown_long.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'brown_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'brown_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'brown_mustache.dmi'
											..()
								if("Red")
									new_mob.overlays += 'hair_red_long.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'red_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'red_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'red_mustache.dmi'
											..()
								if("Blue")
									new_mob.overlays += 'hair_blue_long.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'blue_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'blue_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'blue_mustache.dmi'
											..()
								if("Green")
									new_mob.overlays += 'hair_green_long.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'green_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'green_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'green_mustache.dmi'
											..()

					switch(input("What tint of skin color do you want?", "Character Creation", text) in list ("White (Pale)", "Tan", "Dark Brown"))
						if("White (Pale)")
							new_mob.icon = 'male-white.dmi'
						if("Tan")
							new_mob.icon = 'male.dmi'
						if("Dark Brown")
							new_mob.icon = 'male-black.dmi'


				if("Type A001 (Human w/ different skin colors)")
					new_mob = new /mob/characters/bioandroidtwo()
					new_mob.move = 1
					new_mob.focused = 0
					new_mob.powerlevel = 1000
					new_mob.maxpowerlevel = 1000
					new_mob.strength = 1
					new_mob.rage = 0
					new_mob.rage = 0
					new_mob.stamina = 100
					new_mob.maxstamina = 100
					new_mob.zenni = 3000
					new_mob.will = 0
					new_mob.faceicon = 'default.dmi'
					new_mob.dead = 0
					new_mob.state = "Normal"
					new_mob.kaioken = 0
					new_mob.honor = 0
					new_mob.purity = 0
					new_mob.kitech = "None"
					new_mob.auratech = "None"
					new_mob.kitechlearn = 0
					new_mob.auratechlearn = 0
					new_mob.mother = "None"
					new_mob.father = "None"
					new_mob.focustechlearn = 0
					new_mob.kicolor = "None"
					new_mob.focus = "None"
					new_mob.style = 'style-calming.dmi'
					new_mob.stylename = "Calming"
					new_mob.flightlearn = 0
					new_mob.title = ""
					new_mob.race = "Biological Android"

					switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Bald"))
						if("Bald")
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()

						if("Short")
							new_mob.hair = "Short"
							switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
								if("Black")
									new_mob.overlays += 'hair_black_short.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'black_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'black_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'black_mustache.dmi'
											..()
								if("Brown")
									new_mob.overlays += 'hair_brown_short.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'brown_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'brown_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'brown_mustache.dmi'
											..()
								if("Red")
									new_mob.overlays += 'hair_red_short.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'red_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'red_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'red_mustache.dmi'
											..()
								if("Blue")
									new_mob.overlays += 'hair_blue_short.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'blue_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'blue_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'blue_mustache.dmi'
											..()
								if("Green")
									new_mob.overlays += 'hair_green_short.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'green_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'green_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'green_mustache.dmi'
											..()




						if("Spikey")
							new_mob.hair = "Spikey"
							switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
								if("Black")
									new_mob.overlays += 'hair_black_spikey.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'black_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'black_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'black_mustache.dmi'
											..()
								if("Brown")
									new_mob.overlays += 'hair_brown_spikey.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'brown_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'brown_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'brown_mustache.dmi'
											..()
								if("Red")
									new_mob.overlays += 'hair_red_spikey.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'red_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'red_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'red_mustache.dmi'
											..()
								if("Blue")
									new_mob.overlays += 'hair_blue_spikey.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'blue_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'blue_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'blue_mustache.dmi'
											..()
								if("Green")
									new_mob.overlays += 'hair_green_spikey.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'green_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'green_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'green_mustache.dmi'
											..()



						if("Long")
							new_mob.hair = "long"
							switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
								if("Black")
									new_mob.overlays += 'hair_black_long.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'black_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'black_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'black_mustache.dmi'
											..()
								if("Brown")
									new_mob.overlays += 'hair_brown_long.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'brown_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'brown_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'brown_mustache.dmi'
											..()
								if("Red")
									new_mob.overlays += 'hair_red_long.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'red_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'red_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'red_mustache.dmi'
											..()
								if("Blue")
									new_mob.overlays += 'hair_blue_long.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'blue_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'blue_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'blue_mustache.dmi'
											..()
								if("Green")
									new_mob.overlays += 'hair_green_long.dmi'
									switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
										if("None")
											..()
										if("Goatee")
											new_mob.overlays += 'green_goatee.dmi'
											..()
										if("Goat")
											new_mob.overlays += 'green_goat.dmi'
											..()
										if("Mustache")
											new_mob.overlays += 'green_mustache.dmi'
											..()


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


				if("Type 002 (Blue Dragon)")
					usr.icon = 'bioandroid-one.dmi'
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
					new_mob.zenni = 3000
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
					new_mob.title = ""
					new_mob.race = "Biological Android"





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
			new_mob.zenni = 3000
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
			switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Bald"))
				if("Bald")
					switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
						if("None")
							..()
						if("Goatee")
							new_mob.overlays += 'black_goatee.dmi'
							..()
						if("Goat")
							new_mob.overlays += 'black_goat.dmi'
							..()
						if("Mustache")
							new_mob.overlays += 'black_mustache.dmi'
							..()

				if("Short")
					new_mob.hair = "Short"
					switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
						if("Black")
							new_mob.overlays += 'hair_black_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()
						if("Brown")
							new_mob.overlays += 'hair_brown_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'brown_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'brown_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'brown_mustache.dmi'
									..()
						if("Red")
							new_mob.overlays += 'hair_red_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'red_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'red_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'red_mustache.dmi'
									..()
						if("Blue")
							new_mob.overlays += 'hair_blue_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'blue_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'blue_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'blue_mustache.dmi'
									..()
						if("Green")
							new_mob.overlays += 'hair_green_short.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'green_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'green_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'green_mustache.dmi'
									..()




				if("Spikey")
					new_mob.hair = "Spikey"
					switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
						if("Black")
							new_mob.overlays += 'hair_black_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()
						if("Brown")
							new_mob.overlays += 'hair_brown_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'brown_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'brown_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'brown_mustache.dmi'
									..()
						if("Red")
							new_mob.overlays += 'hair_red_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'red_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'red_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'red_mustache.dmi'
									..()
						if("Blue")
							new_mob.overlays += 'hair_blue_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'blue_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'blue_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'blue_mustache.dmi'
									..()
						if("Green")
							new_mob.overlays += 'hair_green_spikey.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'green_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'green_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'green_mustache.dmi'
									..()



				if("Long")
					new_mob.hair = "long"
					switch(input("What color of hair do you want?", "Character Creation", text) in list ("Black","Brown","Red","Blue","Green"))
						if("Black")
							new_mob.overlays += 'hair_black_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'black_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'black_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'black_mustache.dmi'
									..()
						if("Brown")
							new_mob.overlays += 'hair_brown_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'brown_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'brown_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'brown_mustache.dmi'
									..()
						if("Red")
							new_mob.overlays += 'hair_red_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'red_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'red_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'red_mustache.dmi'
									..()
						if("Blue")
							new_mob.overlays += 'hair_blue_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'blue_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'blue_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'blue_mustache.dmi'
									..()
						if("Green")
							new_mob.overlays += 'hair_green_long.dmi'
							switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
								if("None")
									..()
								if("Goatee")
									new_mob.overlays += 'green_goatee.dmi'
									..()
								if("Goat")
									new_mob.overlays += 'green_goat.dmi'
									..()
								if("Mustache")
									new_mob.overlays += 'green_mustache.dmi'
									..()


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

		if("Changling")
			alert("This race is currently in devolpment!")
			ChooseCharacter()
	switch(input("What alignment do you want? (Its important you know the advantages/disadvantages of each alignment.", "Character Creation", text) in list ("Good", "Evil"))
		if("Good")
			new_mob.alignment = "Good"
			new_mob.random = rand(1,1000)
			if(new_mob.random == 1000)
				if(usr.race == "Saiya-jin")
					world << "<b><font color = green>A new Super Saiya-jin has been born."
					new_mob.overlays -= /obj/hair/spikeyblack
					new_mob.overlays -= /obj/hair/splitblack
					new_mob.overlays -= /obj/hair/longblack
					new_mob.overlays -= /obj/hair/shortblack
					new_mob.overlays -= /obj/hair/goateeblack
					new_mob.overlays -= /obj/hair/goatblack
					new_mob.overlays -= /obj/hair/mustacheblack
					alert("Your character was born a Super Saiya-jin. Do not delete this character.")
					new_mob.strength = 100
					new_mob.powerlevel = 100000
					new_mob.maxpowerlevel = 100000
					new_mob.icon = 'bornsupersaiyan.dmi'
					new_mob.attribute = "Legendary Super Saiya-jin"
				else
					world << "<b><font color = green>The eternal darkness has arrived."
					new_mob.strength = 100
					new_mob.powerlevel = 100000
					new_mob.maxpowerlevel = 100000
					alert("Your character was born a legend. Do not delete this character.")
					new_mob.attribute = "Legend"

			if(new_mob.random < 999 && new_mob.random >= 899)

				alert("Elite: You are superiorly strong. You were born in an Elite Family, which gives you advantage. But you will gain will and honor slower.")
				new_mob.maxpowerlevel += rand(1,1000)
				new_mob.purity -= rand(1,2)
				new_mob.honor -= rand(1,2)
				new_mob.will -= rand(1,2)
				new_mob.powerlevel = new_mob.maxpowerlevel
				new_mob.attribute = "Elite Warrior"
			if(new_mob.random < 898 && new_mob.random >= 700)

				alert("High-Class Warrior: You are a high-class warrior.You have excellent strength, but you are extremely weak in Ki.")
				new_mob.maxpowerlevel += rand(1,105)
				new_mob.powerlevel = new_mob.maxpowerlevel
				new_mob.purity += 1
				new_mob.honor += 1
				new_mob.will += 1
				new_mob.attribute = "High-Class Warrior"
			if(new_mob.random < 699 && new_mob.random >= 400)
				alert("Medium-Class Warrior: You are a medium-class warrior.You are equal in both Ki and Strength.")
				new_mob.maxpowerlevel += rand(1,30)
				new_mob.purity += rand(1,2)
				new_mob.honor += rand(1,2)
				new_mob.will += rand(1,2)
				new_mob.powerlevel = new_mob.maxpowerlevel
				new_mob.attribute = "Medium-Class Warrior"
			if(new_mob.random < 399 && new_mob.random >= 100)
				alert("Low-Class Warrior: You are a low-class warrior. You are weak at start, but will become stronger than most. You have good Will, Honor, and Purity.")
				new_mob.maxpowerlevel += rand(1,5)
				new_mob.purity += rand(3,5)
				new_mob.honor += rand(3,5)
				new_mob.will += rand(3,5)
				new_mob.powerlevel = new_mob.maxpowerlevel
				new_mob.attribute = "Low-Class Warrior"
			if(new_mob.random < 99 && new_mob.random >= 1)
				alert("Peasant Warrior: You are a peasant warrior. You are very weak at start, but will become stronger than most. You have awesome Will, Honor, and Purity. The legendary Kakarotto was this.")
				new_mob.purity += rand(5,10)
				new_mob.honor += rand(5,10)
				new_mob.will += rand(5,10)
				new_mob.powerlevel = new_mob.maxpowerlevel
				new_mob.attribute = "Peasant Warrior"


		if("Evil")
			new_mob.alignment = "Evil"
			new_mob.random = rand(1,1000)
			if(new_mob.random == 1000)
				if(usr.race == "Saiya-jin")
					world << "<b><font color = green>A new Super Saiya-jin has been born."
					new_mob.overlays -= /obj/hair/spikeyblack
					new_mob.overlays -= /obj/hair/splitblack
					new_mob.overlays -= /obj/hair/longblack
					new_mob.overlays -= /obj/hair/shortblack
					new_mob.overlays -= /obj/hair/goateeblack
					new_mob.overlays -= /obj/hair/goatblack
					new_mob.overlays -= /obj/hair/mustacheblack
					alert("Your character was born a Super Saiya-jin. Do not delete this character.")
					new_mob.strength = 100
					new_mob.powerlevel = 100000
					new_mob.maxpowerlevel = 100000
					new_mob.icon = 'bornsupersaiyan.dmi'
					new_mob.attribute = "Legendary Super Saiya-jin"
				else
					world << "<b><font color = green>The eternal darkness has arrived."
					new_mob.strength = 100
					new_mob.powerlevel = 100000
					new_mob.maxpowerlevel = 100000
					alert("Your character was born a legend. Do not delete this character.")
					new_mob.attribute = "Legend"
			if(new_mob.random < 999 && new_mob.random >= 899)

				alert("Elite: You are superiorly strong. You were born in an Elite Family, which gives you advantage. But you will gain will and honor slower.")
				new_mob.maxpowerlevel += rand(1,1000)
				new_mob.purity -= rand(1,2)
				new_mob.honor -= rand(1,2)
				new_mob.will -= rand(1,2)
				new_mob.powerlevel = new_mob.maxpowerlevel
				new_mob.attribute = "Elite Warrior"
			if(new_mob.random < 898 && new_mob.random >= 700)

				alert("High-Class Warrior: You are a high-class warrior.You have excellent strength, but you are extremely weak in Ki.")
				new_mob.maxpowerlevel += rand(1,25)
				new_mob.powerlevel = new_mob.maxpowerlevel
				new_mob.purity += 1
				new_mob.honor += 1
				new_mob.will += 1
				new_mob.attribute = "High-Class Warrior"
			if(new_mob.random < 699 && new_mob.random >= 400)
				alert("Medium-Class Warrior: You are a medium-class warrior.You are equal in both Ki and Strength.")
				new_mob.maxpowerlevel += rand(1,10)
				new_mob.purity += rand(1,2)
				new_mob.honor += rand(1,2)
				new_mob.will += rand(1,2)
				new_mob.powerlevel = new_mob.maxpowerlevel
				new_mob.attribute = "Medium-Class Warrior"
			if(new_mob.random < 399 && new_mob.random >= 100)
				alert("Low-Class Warrior: You are a low-class warrior. You are weak at start, but will become stronger than most. You have good Will, Honor, and Purity.")
				new_mob.maxpowerlevel += rand(1,5)
				new_mob.purity += rand(3,5)
				new_mob.honor += rand(3,5)
				new_mob.will += rand(3,5)
				new_mob.powerlevel = new_mob.maxpowerlevel
				new_mob.attribute = "Low-Class Warrior"
			if(new_mob.random < 99 && new_mob.random >= 1)
				alert("Peasant Warrior: You are a peasant warrior. You are very weak at start, but will become stronger than most. You have awesome Will, Honor, and Purity. The legendary Kakarotto was this.")
				new_mob.purity += rand(5,10)
				new_mob.honor += rand(5,10)
				new_mob.will += rand(5,10)
				new_mob.powerlevel = new_mob.maxpowerlevel
				new_mob.attribute = "Peasant Warrior"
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
					switch(input("What icon do you want to use?", "Icon Choose") in list ("Goku","Gohan","Vegeta","Trunks","Goten","Kame","Dende","Turles","Vegeta2"))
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

	if(new_mob.random == 50)
		switch(input("You have been born a Buu Demon. Do you wish to keep this? Or continue old character?",text) in list ("Make Buu Demon","Keep Old Character"))
			if("Make Buu Demon")
				new_mob.move = 1
				new_mob.focused = 0
				new_mob.powerlevel = 5
				new_mob.maxpowerlevel = 5
				new_mob.strength = 1
				new_mob.rage = 0
				new_mob.rage = 0
				new_mob.stamina = 100
				new_mob.maxstamina = 100
				new_mob.state = ")v(ajin"
				new_mob.kaioken = 0
				new_mob.zenni = 3000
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
				new_mob.race = "Buu Demon"
				new_mob.icon = 'buu.dmi'
				new_mob.maxpowerlevel += rand(1,15000)
				new_mob.contents += new /obj/wrap
				new_mob.contents += new /obj/regen
				new_mob.contents += new /obj/uniscan
				new_mob.contents += new /obj/kiabsorb
				new_mob.contents += new /obj/Kaioken
	else
		..()
	switch(input("Do you wish to be under the watchful eye of the NPP? (People under 5,000 powerlevel cannot attack or be attacked.","NPP", text) in list ("Yes","No"))
		if("Yes")
			new_mob.npp = 1
		if("No")
			new_mob.npp = 0

	new_mob.name = char_name
	new_mob.kak = new_mob.overlays
	src.client.mob = new_mob
	var/turf/first_location = locate(21,9,1)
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
		loc = locate(last_x, last_y, last_z)

	proc
		sample_report()
			src << "<br><br>Statisics:<br><tt>Race</tt>: <u>[usr.race]</u><br><tt>Alignment</tt>: <u>[usr.alignment]</u><br><tt>Special Attribute</tt>: <u>[usr.attribute]"
			src << "<b><br>Note: Do not use words like 'ur' or 'plz' or 'thx'..If your too stupid to spell them out, you are too stupid to play this game."
			src << "<br><br>DO NOT USE NUMBERS IN YOUR NAME!!!"
			src << "<br>Also, <b>SAVE OFTEN</b>, incase the server crashes."
			src << "<br>Read the rules, located in the Help Book. Remember, <b><u><font color =red>IGNORANCE IS NOT AN EXCUSE."
			src << "<br>Because of the Inner Strength bug abuse, there was a PWIPE. Shame on you all."
