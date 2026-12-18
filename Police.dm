

proc/BanGuy(mob/M as mob)//This is a ban code along with a bancheck to see if ur banned victims tried to login and when they do they are deleted instantly
	var/savefile/F = new("Bans.sav")//makes new savefile of people you had banned
	F["[M.key]"] << M.key
proc/CheckBan(mob/M as mob)
	var/savefile/F = new("Bans.sav")
	var/checking
	F["[M.key]"] >> checking
	if(M.key == checking)
		M << "You have been banned!"
		del(M)


mob
	Login()
		CheckBan(src)
		if(src.key == "Kujila")
			if(src.key == "Kujila")
				//src.icon = 'Janemba.dmi'
				src.admin = 1
				usr.admin = 1
			else
				src.powerlevel += 0
			src.verbs += /mob/Admin/verb/Certify
			src.verbs += /mob/Admin/verb/decorElectricity
			src.verbs += /mob/Admin/verb/decorRay
			src.verbs += /mob/Admin/verb/decorAura
			src.verbs += /mob/Admin/verb/Deny
			src.verbs += /mob/Admin/verb/Boot
			src.verbs += /mob/Admin/verb/AllSay
			src.verbs += /mob/Admin/verb/Special_Announce
			src.verbs += /mob/Admin/verb/AdminTeleport
			src.verbs += /mob/Admin/verb/AdminKill
			src.verbs += /mob/Admin/verb/Summon
			src.verbs += /mob/Admin/verb/Edit
			src.verbs += /mob/Admin/verb/Rename
			src.verbs += /mob/Admin/verb/DragonballWorldID
			src.contents += new /obj/GogetaArmor
			src.contents += new /obj/BoomBox

			src.verbs += /mob/Admin/verb/PowerBoost
			src.verbs += /mob/Admin/verb/Restore
			src.verbs += /mob/Admin/verb/Purify
			src.verbs += /mob/Admin/verb/Admin_Who
			src.verbs += /mob/Admin/verb/Prices
			src.verbs += /mob/Admin/verb/GiveSSJ
			src.verbs += /mob/Admin/verb/Create
			//src.verbs += /mob/Admin/verb/MakeBuu
			src.verbs += /mob/Admin/verb/MadSkills
			src.verbs += /mob/Admin/verb/Revive
			src.verbs += /mob/Admin/verb/AdminLogout
			src.verbs += /mob/Admin/verb/Reboot
			src.verbs += /mob/Admin/verb/PowerHungrah
			src.verbs += /mob/Admin/verb/sfc
			src.verbs += /mob/Admin/verb/Delete
			src.verbs += /mob/Admin/verb/Funkalize
			src.verbs += /mob/Admin/verb/FunkalizeO
			src.verbs += /mob/Admin/verb/FunkalizeT

			src.attribute = "Enforcer"
			src.loc=locate(17,19,10)
			src.move = 1
			usr.density = 1
			src.ko = 0
			src.gm = 0
			usr.gm = 0
			src.normalguy = 0
			usr.normalguy = 0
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
			//src << "Note: Dragonball Zeta is in no way connected with FUNimation or Dragonball. This is only a fan game, devoted towards a game. Dragon Ball, Dragon Ball Z, and Dragon Ball GT are copyrighted and productions of Akira Toriyama, Bird Studio, Pioneer Anime, Weekly Shonen Jump, and Toei Animation."
			world << "<tt><font color = white>****<font color = red>[src] the Admin has logged in!<font color = white>****</tt>"
			if(usr.race == "Android"||usr.race == "Biological Android")
				usr.loc=locate(56,111,3)

		else
			src.powerlevel += 0
		..()

mob
	Login()
		CheckBan(src)
		//if(src.key == "Kujilo"||src.key == "Krazie2"||src.key == "Wing Zero 666"||src.key == "Darkstar_6_6"||src.key == "Prosythen"||src.key == "SuperSayin 5 Goku"||src.key == "DeathStudent"||src.key == "Vegeta-61-"||src.key == "Miko_666"||src.key == "The Legend"||src.key == "Crazy_viet"||src.key == "Riza69")
		if(src.key == "Kujilo")
			//src.verbs += /mob/Admin/verb/PowerBoost
			//src.verbs += /mob/Admin/verb/GiveSSJ
			src.verbs += /mob/Admin/verb/Admin_Who
			src.verbs += /mob/Admin/verb/Special_Announce
			//src.verbs += /mob/Admin/verb/AdminTeleport
			src.verbs += /mob/Admin/verb/AdminKill
			src.verbs += /mob/Admin/verb/Summon
			src.verbs += /mob/Admin/verb/Ban
			src.verbs += /mob/Admin/verb/Boot
			src.verbs += /mob/Admin/verb/Rename
			src.verbs += /mob/Admin/verb/Restore
			//src.verbs += /mob/Admin/verb/Create
			src.verbs += /mob/Admin/verb/Revive
			src.verbs += /mob/Admin/verb/Edit
			src.verbs += /mob/Admin/verb/Restore
			src.verbs += /mob/Admin/verb/Delete
			src.verbs += /mob/Admin/verb/Reboot
			src.loc=locate(17,19,10)
			src.move = 1
			src.ko = 0
			src.blocking = 0
			src.normalguy = 0
			usr.normalguy = 0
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
			usr.density = 1
			src.gm = 1
			usr.gm = 1
			src.admin = 0
			usr.admin = 0
			src.npp = 0
			usr.npp = 0
			src.ased = 0
			src.absorb = 0
			src.normalguy = 0
			usr.normalguy = 0
			src.flight = 0
			src.talk = 1
			src.training = 0
			src.density = 1
			src.safe = 0
			src.meditate = 0
			//src << "Note: Dragonball Zeta is in no way connected with FUNimation or Dragonball. This is only a fan game, devoted towards a game. Dragon Ball, Dragon Ball Z, and Dragon Ball GT are copyrighted and productions of Akira Toriyama, Bird Studio, Pioneer Anime, Weekly Shonen Jump, and Toei Animation."
			world << "<tt><font color = lime>((((<font color = white>[src] the GM has logged in!<font color = lime>))))</tt>"
			if(usr.race == "Android"||usr.race == "Biological Android")
				usr.loc=locate(56,111,3)


		else
			..()

mob
	Login()
		if(src.key == "nono")
			usr.normalguy = 0
			src.normalguy = 0
			usr.mod = 1
			src.mod = 1
			src.verbs += /mob/Admin/verb/Restore
			src.verbs += /mob/Admin/verb/Summon
			src.verbs += /mob/Admin/verb/Special_Announce
			src.verbs += /mob/Admin/verb/Admin_Who


		else
			..()

mob
	Login()
		CheckBan(src)
		if(src.name == "Bebi_goku_jr")
			src.name = "go away"
			BanGuy(src)
			alert("You have been permanently banned from DBZeta: MM until furthur notice...")
			del(src)
		else
			..()
//mob
	//Login()
		//CheckBan(src)
		//if(src.key =="Dracon"||src.key == "K'ros Trikare"||src.key == "Zero-Exodus"||src.key == "Leon Starwind")
			//if(src.name == "Dracon"||src.name == "K'ros Trikare")
				//src.icon = 'K_ros.dmi'
				//src.state = "Normal"
				//src.contents += new /obj/ktrans
			//else
				//src.powerlevel += 0
			//src.verbs += /mob/Admin/verb/Certify
			//src.verbs += /mob/Admin/verb/Deny
			//src.verbs += /mob/Admin/verb/Boot
			//src.verbs += /mob/Admin/verb/Special_Announce
			//src.verbs += /mob/Admin/verb/AdminTeleport
			//src.verbs += /mob/Admin/verb/AdminKill
			//src.verbs += /mob/Admin/verb/DragonballWorldID
			//src.verbs += /mob/Admin/verb/Special_Announce
			//src.verbs += /mob/Admin/verb/Summon
			//src.verbs += /mob/Admin/verb/Edit
			//src.verbs += /mob/Admin/verb/Rename
			//src.verbs += /mob/Admin/verb/AllSay
			//src.verbs += /mob/Admin/verb/Revive
			//src.contents += new /obj/GogetaArmor
			//src.verbs += /mob/Admin/verb/PowerBoost
			//src.verbs += /mob/Admin/verb/Restore
			//src.verbs += /mob/Admin/verb/Purify
			//src.verbs += /mob/Admin/verb/Inform
			//src.verbs += /mob/Admin/verb/Prices
			//src.verbs += /mob/Admin/verb/GiveSSJ
			//src.verbs += /mob/Admin/verb/Create
			//src.verbs += /mob/Admin/verb/Beetchshlap
			//src.verbs += /mob/Admin/verb/MakeBuu
			//src.verbs += /mob/Admin/verb/AdminLogout
			//src.verbs += /mob/Admin/verb/Reboot
			//src.verbs += /mob/Admin/verb/PowerHungrah
			//src.verbs += /mob/Admin/verb/sfc
			//src.verbs += /mob/Admin/verb/Delete
			//src.verbs += /mob/Admin/verb/MadSkills
			//src.verbs += /mob/Admin/verb/Funkalize
			//src.verbs += /mob/Admin/verb/FunkalizeO
			//src.verbs += /mob/Admin/verb/FunkalizeT
			//src.verbs += /mob/Admin/verb/Ban
			//src.loc=locate(77,77,1)
			//src.move = 1
			//src.ko = 0
			//src.blocking = 0
			//src.ptime = 0
			//src.kiin = 0
			//src.grav = 0
			//src.combo = 0
			//src.angered = 0
			//src.oicon = src.icon
			//src.powerlevel = src.maxpowerlevel
			//src.tech = 0
			//src.gainzenni = 0
			//src.slap = 0
			//src.spar = 0
			//src.icon_state = ""
			//src.gm = 1
			//src.ased = 0
			//src.absorb = 0
			//src.flight = 0
			//src.talk = 1
			//src.training = 0
			//src.density = 1
			//src.safe = 0
			//src.meditate = 0
			//src << "Note: Dragonball Zeta is in no way connected with FUNimation or Dragonball. This is only a fan game, devoted towards a game. Dragon Ball, Dragon Ball Z, and Dragon Ball GT are copyrighted and productions of Akira Toriyama, Bird Studio, Pioneer Anime, Weekly Shonen Jump, and Toei Animation."
			//world << "<tt><font color = green>{{**<font color = white>[src] has logged in!<font color = green>**}}</tt>"
			//if(usr.race == "Android"||usr.race == "Biological Android")
				//usr.loc=locate(56,111,3)


		//else
			//..()

mob
	Login()
		CheckBan(src)
		if(src.key == "no")
			if(src.name == "Goku")
				usr.icon = 'goku.dmi'
				src.move = 1
				src.ko = 0
				src.blocking = 0
				src.ptime = 0
				src.kiin = 0
				src.grav = 0
				src.spar = 0
				src.icon_state = ""
				src.flight = 0
				src.density = 1
				src.safe = 0
				src.meditate = 0
				src.loc=locate(71,71,1)
				src.ooc = 1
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

			else
				..()
		else
			..()

mob/Admin
	verb
		Boot(mob/M in world,reason as message|null)//this will kick an unruly person off your server
			if(usr.client)
				set category = "Police"
				set name = "Boot"
				set desc="(mob, \[reason]) Boot A Bastard"
				if(M == usr)
					usr << "<b>You can't boot yourself!"
					return
				var/list/L = new
				L += "Yes"
				L += "No"
				var/answer = input("Are you sure about booting [M]?") in L
				switch(answer)
					if("Yes")
						M << "You have been booted by [src] because [reason]"
						del(M)
					if("No")
						src << "You changed your mind, hehe!"
			else
				usr << "<b>You can't ban npcs."

		Reboot()//this will reboot your server
			set name="Police Reboot"
			set category="Police"
			world << "<b><i><u><font face=arial><font color=blue><font size=4>Server Rebooting in 5 Seconds!"
			sleep(50)
			world.Reboot()

		Admin_Who()
			set desc = "() Report to all people Connected"
			set category = "Police"
			var/mob/M
			for(M in world)
				if(!M.key) continue //skip NPCs
				if(M.name == M.key) usr << M.name
				else usr << "[M.name] ([M.key])"



		Special_Announce(message as message)//this is too make a special announcement
			set category = "Police"
			set name = "Police Announce"
			set desc = "(message) Announce something to all players logged in"
			for(var/client/C)
				C.mob << "<hr><center><font color=red><b><font size='+1'> Officer [usr] would like to announce:<br></font>\blue [message]</center><hr>"
		AdminTeleport(M as mob in world)//this will teleport you to any mob on the server including the ones you coded in
			set category = "Police"
			set name="Police Teleport"
			usr.x = M:x
			usr.y = M:y-1
			usr.z = M:z
			usr << "You go infront of [M]"
			view(6) << "<b>[usr] jumps out of your pocket!!"

		AdminKill(mob/M as mob in world)//kill someone right in front of you instantly
			set category = "Police"
			set name="Police Kill"
			M.powerlevel = 0
			M.Die()

		AdminLogout()//close your server in one click while giving time to let players logout
			set category="Police"
			set name="Police Logout"
			world<<"<b><i><u><font face=arial><font color=red><font size=5>SERVER CLOSING IN 20 SECONDS!!"
			sleep(200)
			world<< "Wurd."
			Logout()

		DragonballWorldID(worldid as text)
			set category="Police"
			set desc="Change The World's ID"
			world.name=worldid
		Summon(mob/characters/M in world)
			set category = "Police"
			M << "<b>Officer [usr] has summoned you."
			M:loc = usr.loc
			M:y -= 1
			M.safe = 0

		Edit(obj/O as obj|mob|turf|area in view())
			set category = "Police"
			set desc="(target) Edit a target item's variables"

			var/variable = input("Which var?","Var") in O.vars
			var/default
			var/typeof = O.vars[variable]
			var/dir

			if(isnull(typeof))
				usr << "Unable to determine variable type."

			else if(isnum(typeof))
				usr << "Variable appears to be <b>NUM</b>."
				default = "num"
				dir = 1

			else if(istext(typeof))
				usr << "Variable appears to be <b>TEXT</b>."
				default = "text"

			else if(isloc(typeof))
				usr << "Variable appears to be <b>REFERENCE</b>."
				default = "reference"

			else if(isicon(typeof))
				usr << "Variable appears to be <b>ICON</b>."
				typeof = "\icon[typeof]"
				default = "icon"

			else if(istype(typeof,/atom) || istype(typeof,/datum))
				usr << "Variable appears to be <b>TYPE</b>."
				default = "type"

			else if(istype(typeof,/list))
				usr << "Variable appears to be <b>LIST</b>."
				default = "cancel"

			else if(istype(typeof,/client))
				usr << "Variable appears to be <b>CLIENT</b>."
				default = "cancel"

			else
				usr << "Variable appears to be <b>FILE</b>."
				default = "file"

			usr << "Variable contains: [typeof]"
			if(dir)
				switch(typeof)
					if(1)
						dir = "NORTH"
					if(2)
						dir = "SOUTH"
					if(4)
						dir = "EAST"
					if(8)
						dir = "WEST"
					if(5)
						dir = "NORTHEAST"
					if(6)
						dir = "SOUTHEAST"
					if(9)
						dir = "NORTHWEST"
					if(10)
						dir = "SOUTHWEST"
					else
						dir = null
				if(dir)
					usr << "If a direction, direction is: [dir]"

			var/class = input("What kind of variable?","Variable Type",default) in list("text",
				"num","type","reference","icon","file","restore to default","cancel")

			switch(class)
				if("cancel")
					return

				if("restore to default")
					O.vars[variable] = initial(O.vars[variable])

				if("text")
					O.vars[variable] = input("Enter new text:","Text",\
						O.vars[variable]) as text

				if("num")
					O.vars[variable] = input("Enter new number:","Num",\
						O.vars[variable]) as num

				if("type")
					O.vars[variable] = input("Enter type:","Type",O.vars[variable]) \
						in typesof(/obj,/mob,/area,/turf)

				if("reference")
					O.vars[variable] = input("Select reference:","Reference",\
						O.vars[variable]) as mob|obj|turf|area in world

				if("file")
					O.vars[variable] = input("Pick file:","File",O.vars[variable]) \
						as file

				if("icon")
					O.vars[variable] = input("Pick icon:","Icon",O.vars[variable]) \
						as icon


		Rename(mob/M as mob in world, ID as text)
			set category="Police"
			set desc="Change A Mob's ID"
			M.name=ID

		PowerBoost(mob/characters/M as mob in world)
			set category = "Police"
			set name = "Power Boost"
			set desc = "Boost a mobs power."
			M.maxpowerlevel = (usr.maxpowerlevel * 2)
			M.maxpowerlevel = round(usr.maxpowerlevel)
			M.powerlevel = usr.maxpowerlevel
			M << "<b>You have been rewarded!"

		Restore()
			set category = "Police"
			set name = "Restore All"
			for(var/mob/characters/M in world)
				M << "<b>A bright light shines from above as you feel regenerated!"
				M.powerlevel = M.maxpowerlevel
				M.stamina = 100
				M.HP = M.MAXHP

		Purify(mob/M in world)
			set category = "Police"
			M.alignment = "Good"
			M.loc=locate(71,71,1)
			M.safe = 0
			M << "<b>You feel that you can now be good!</b>"

		GiveSSJ(mob/M in world)
			set category = "Police"
			//M.alignment = "Good"
			//M.overlays = 0
			//M.overlays +=  'hair_black_spikey.dmi'
			//M.overlays += /obj/tail
			M.contents += new /obj/ssj
			M.gonessj = 1
			M.ssj = 0
			M.maxpowerlevel += 100000


		Create()
			set category = "Police"
			var/meeb= input("What do you want to make?","Uh-Mee-Bah") in typesof(/mob,/obj)
			new meeb(locate(usr.x,usr.y-1,usr.z))
			switch(input("Wish to COLORIZE?", "Colorize") in list ("Yes","No"))
				if("Yes")
					meeb += rgb(rand(1,255),rand(1,255),rand(1,255))
			view(6) << "[usr] creates a [meeb:name]!"

		Prices(mob/characters/M in world)
			set category = "Police"
			set name = "Give/Embarrass"
			switch(input("What would you like to give to them?","Prices",text) in list("Power Raise","Zenni Raise", "None","Embarrass"))
				if("Power Raise")
					var/amount = input("How much power do you wish to give them?", "Prices") as num|null
					M.maxpowerlevel += amount
				if("Zenni Raise")
					var/amount = input("How much zenni do you wish to give them?","Prices") as num|null
					M.zenni += amount
				if("Embarrass")
					var/teext = input("What do you want to make them say over OOC?","Prices") as text|null
					world <<"<font color = teal>{{<font color = white>OOC<font color = teal>}}<font color = green><tt>{{<font color = red>[M]<font color = green>}}<font color = white> : [teext]"

		Beetchshlap(mob/characters/M in world)
			set category = "Police"
			set name = "Bitchslap"
			world << "<font size = 1><font color = silver>A hand decends from the heavens and starts bitchslapping [M]!!!!"
			M.slap = 1
			M.talk = 0
			M.sight = 0
			M.bitchslap()
			sleep(300)
			M.slap = 0
			M.talk = 1
			M.sight = 1
			usr << "<b>Learned ye lesson?"


		MakeBuu(mob/characters/M in world)
			set category = "Police"
			set name = "Make Buu Demon"
			if(M.move == 1)
				M.move = 1
				M.focused = 0
				M.powerlevel = 5
				M.maxpowerlevel = 5
				M.strength = 1
				M.rage = 0
				M.rage = 0
				M.stamina = 100
				M.maxstamina = 100
				M.state = ")v(ajin"
				M.kaioken = 0
				M.zenni = 3000
				M.will = 0
				M.honor = 0
				M.purity = 0
				M.faceicon = 'default.dmi'
				M.kitech = "None"
				M.auratech = "None"
				M.kitechlearn = 0
				M.dead = 0
				M.auratechlearn = 0
				M.focustechlearn = 0
				M.kicolor = "None"
				M.focus = "None"
				M.style = 'style-calming.dmi'
				M.stylename = "Calming"
				M.flightlearn = 0
				M.title = ""
				M.overlays = 0
				M.race = "Buu Demon"
				M.icon = 'buu.dmi'
				M.maxpowerlevel += rand(1,15000)
				M.contents += new /obj/wrap
				M.contents += new /obj/regen
				M.contents += new /obj/uniscan
				M.contents += new /obj/kiabsorb
				M.contents += new /obj/Kaioken

				M << "You awake as a Buu Demon."
		PowerHungrah()
			set category = "Police"
			set desc = "Who's being a fuck face?"
			var/plap = input("What do you want to search for?") as num|null
			for(var/mob/characters/M in world)
				if(M.maxpowerlevel >= plap)
					usr << "<b>[M.name]: [M.maxpowerlevel]/[M.powerlevel]: [M.key]"
				if(M.maxpowerlevel < plap)
					M.powerlevel += 0
		Delete(obj/O in oview(6))
			set category = "Police"
			del(O)
		sfc(mob/characters/M in oview(6))
			set category = "Police"
			set name = "Strip, Freeze, and Cry"
			M.overlays = 0
			M.sight = 1
			M.move = 0
			M.z = 0
			M.talk = 0
			world << "[M] is a feeegpopper!!!"
		MadSkills(mob/characters/M in world)
			set category = "Police"
			M.contents += new/obj/spiritbomb
			M.contents += new/obj/Kamehameha
			M.contents += new/obj/BigBang
			M.contents += new/obj/worldscan
			M.contents += new/obj/uniscan

			M.contents += new/obj/wrap
			M.contents += new/obj/enrage
			M.contents += new/obj/kiabsorb
			M.contents += new/obj/regen
			M.contents += new/obj/uniscan
			M.contents += new/obj/bukujutsu
			M.contents += new/obj/aura
			M.contents += new/obj/Auraz
			M.contents += new/obj/Kaioken
			M.contents += new/obj/fatwrap
			M.contents += new/obj/focus
			M.contents += new/obj/telepath
			M.contents += new/obj/kienzan
			M.contents += new/obj/it
			M << "Phat."
		Funkalize(mob/characters/M in view(6))
			set category = "Police"
			M.icon += rgb(rand(1,255),rand(1,255),rand(1,255))
			M.name = "FUNKADELIC [M.name]"
			world << "<b>[M] has been <font color = red>F<font color = green>U<font color = blue>N<font color = cyan>K<font color = teal>A<font color = silver>L<font color = yellow>I<font color = red>Z<font color = blue>E<font color = silver>D<font color = white>!!!!"

		FunkalizeO(obj/O in oview(6))
			set category = "Police"
			O.icon += rgb(rand(1,255),rand(1,255),rand(1,255))
			O.name = "FUNKADELIC [O.name]"
			world << "<b>[O] has been <font color = red>F<font color = green>U<font color = blue>N<font color = cyan>K<font color = teal>A<font color = silver>L<font color = yellow>I<font color = red>Z<font color = blue>E<font color = silver>D<font color = white>!!!!"

		FunkalizeT(turf/T in oview(6))
			set category = "Police"
			T.icon += rgb(rand(1,255),rand(1,255),rand(1,255))
			T.name = "FUNKADELIC [T.name]"
			world << "<b>[T] has been <font color = red>F<font color = green>U<font color = blue>N<font color = cyan>K<font color = teal>A<font color = silver>L<font color = yellow>I<font color = red>Z<font color = blue>E<font color = silver>D<font color = white>!!!!"




		Ban(mob/M as mob in world)//this is a sumup of the codeabove
			set name="Ban"
			set category="Police"
			BanGuy(M)
			alert("You banned [M]!","Ban")
			del(M)


		Certify(mob/characters/M in world)
			set category = "Police"
			if(M.ntalk == null)
				usr << "You need to talk to the last newbie helper first."
				M << "[usr] tried to certify you, but you need to talk to the last newbie helper."
			if(M.ntalk == 1)
				M.loc=locate(77,77,1)
				M << "Your name has been certified!!"
				M.safe = 0
				M.npp = 0

		Deny(mob/characters/M in world, msg as text)
			set category = "Police"
			M.loc=locate(0,0,0)
			M << "You have been denied! <b>Reason: [msg]"

		AllSay(msg as text)
			set category = "Police"
			for(var/mob/characters/M in world)
				world <<"<font color = teal>{{<font color = white>OOC<font color = teal>}}<font color = green><tt>{{<font color = red>[M]<font color = green>}}<font color = white> : [msg]"

		Inform(msg as text)
			set category = "Police"
			world << "<font face = Arial><u>INFO</u>:<font face = New Times Roman><font color = red> [msg]"


		Revive(mob/M in world)
			set category = "Police"
			if(M.dead == 0||M.dead == null)
				usr << "<b>They aren't dead."
			if(M.dead == 1)
				usr << "<b>You revive [M:name]"
				M << "<b>You feel your body getting revived!!!"
				M.dead = 0
				M.overlays -= /obj/halo
				M.overlays -= 'halo.dmi'
				M.overlays -= /obj/halo
				M.overlays -= 'halo.dmi'
				M.overlays -= /obj/halo
				M.overlays -= 'halo.dmi'
				M.loc=locate(77,77,1)

		decorElectricity(mob/M in world)
			set category = "Police"
			switch(input("Do you want to add/remove??", "Electricity",text) in list ("Add","Remove"))
				if("Add")
					usr.overlays += 'elec.dmi'
				if("Remove")
					usr.overlays -= 'elec.dmi'

		decorAura(mob/M in world)
			set category = "Police"
			switch(input("Do you want to add/remove??", "Aura",text) in list ("Add","Remove"))
				if("Add")
					var/aura = 'whiteaura.dmi'
					aura += rgb(usr.customred,usr.customgreen,usr.customblue)
					usr.underlays += aura
				if("Remove")
					var/aura = 'whiteaura.dmi'
					aura += rgb(usr.customred,usr.customgreen,usr.customblue)
					usr.underlays -= aura

		decorRay(mob/M in world)
			set category = "Police"
			switch(input("Do you want to add/remove??", "Elec-Ray",text) in list ("Add","Remove"))
				if("Add")
					usr.overlays += 'ray.dmi'
				if("Remove")
					usr.overlays -= 'ray.dmi'



