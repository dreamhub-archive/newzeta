atom/movable
	var
		powerlevel
		maxpowerlevel
		strength
		mother
		mod
		auratwo
		father
		move
		recalloff
		orem
		subscriber
		oicon
		oname
		killedboss
		kameblastlearn
		guy
		sand
		vernineteen
		narret
		zalzak
		transone
		resttime
		rest
		transtwo
		ooc
		rhair = 0
		flevel
		chose
		ntalk
		en
		already
		fatw
		normalguy
		entime
		trainpl
		majined
		talky
		tayio
		bhair = 0
		ghair = 0
		ack
		gm
		admin
		moon
		hash = 0
		farkd
		customred
		customblue
		customgreen
		aura
		ooh
		gave
		follow
		plarper
		poratta
		training
		absorb
		gonefat
		gonepunk
		gonekid
		kame
		fuse
		medtime
		angered
		kak
		npc
		befriend
		ragename
		faceicon
		slap
		maxbase
		majin
		klevel
		plevel
		opl
		gonessj
		gonesemi
		goneperf
		counter
		ssj
		bloodline
		unlock
		tapion
		oldzenni
		ofaceicon
		firsthair
		gainzenni
		rage
		ased
		stamina
		heal
		state
		talk
		tech
		safe
		maxstamina
		will
		bubbles
		honor
		purity
		race
		inabattle
		alignment
		title
		npp
		gravtime
		zenni
		kaioken
		prefix
		powered
		ko
		blocking
		spar
		ptime
		kiloc
		kiin
		dead
		focustech
		focustechlearn
		focused
		worn
		attribute
		master

		grav
		kitech
		auratech
		kicolor
		combo
		focus
		kitechlearn
		auratechlearn
		kicolorlearn
		focuslearn
		kaiolearn
		spiritlearn
		itlearn
		style
		stylename
		hair

		lift
		random
		meditate

		flight
		flightlearn


mob/proc
	updatee()
		usr.powerlevel += 0
		usr.icon = usr.icon
		sleep(5)

mob
	Stat()
		statpanel("[src]'s Statistics")
		stat(src)
		stat("")
		stat("[src.name] [title]", "")
		stat("")
		//stat("Powerlevel:", "[num2text(powerlevel,100)]")
		//stat("Maximum Powerlevel:", "[num2text(maxpowerlevel,100)]")
		//stat("Stamina:","[stamina]%")
		//stat("Fighting Status:","[flevel]")
		//stat("Will:", "[will]")
		//stat("Honor:","[honor]")
		//stat("Purity:", "[purity]")
		//stat("Zenni:", "[zenni]")
		stat("Hit Points: [HP]/[MAXHP]")
		stat("Attack: [attack]")
		stat("Defense: [defense]")
		stat("Hit %: [hit]")
		stat("Evade %: [evade]")
		stat("Agility: [agility]")
		stat("Level: [level]")
		stat("Experience: [exp]/[expreq]")
		stat("Zenni: [zenni]")
		//if(usr.plevel > usr.klevel)
		//	usr.flevel = "Experienced in Punching"
		//if(usr.plevel < usr.klevel)
		//	usr.flevel = "Experienced in Kicking"
		//if(usr.plevel == usr.klevel)
		//	usr.flevel = "Balanced"

mob
	proc
		meditate()
			if(usr.meditate == 0)
				usr.powerlevel += 0
			if(usr.meditate == 1)
				usr.stamina -= rand(0,1)
				usr.random = rand(1,2)
				if(usr.random == 2)
					usr.maxpowerlevel += rand(10,25)
				usr.random = rand(1,30)
				if(usr.random == 30)
					usr << "<b><font size = 2>You feel more purified."
					usr.purity += 1
					usr.random = rand(1,29)
				if(usr.random == 29)
					usr << "<b><font size = 2>You feel more honor enter your blood."
					usr.honor += 1
					usr.random = rand(1,28)
				if(usr.random == 28)
					usr << "<b><font size = 2>You get more will to fight."
					usr.will += 1
				usr.FlightLearn()
				usr.AuraTechLearn()
				usr.KiTechLearn()
				usr.FocusLearn()
				usr.AuraMake()
				if(usr.stamina >= 100)
					usr.stamina = 100
				if(usr.stamina <= 0)
					usr.stamina = 0
				if(usr.stamina <= 1)
					usr << "<b>You stumble to your knees and gasp for air,..."
					usr.meditate = 0
					src.meditate = 0
					usr.stamina = 1
					usr.medtime = 1
					usr.move = 1
					usr.icon_state = ""
					sleep(100)
					usr.meditate = 0
					usr.medtime = 0

				sleep(1)
				usr.meditate()
//mob
//	verb
//		Meditate()
//			set category = "Training"
//			set name = "Train"
//			if(usr.flight == 1)
//				usr << "Not while flying."
//			if(usr.rest == 1)
//				usr << "Not while resting."
//			if(usr.flight == 0)
//				if(usr.meditate == 1)
//					if(usr.medtime == 1)
//						usr << "You need to wait 10 seconds before continuing training."
//					if(usr.medtime == 0||usr.medtime == null)
//						usr << "<b>You stop training..."
//						usr.meditate = 0
//						src.meditate = 0
//						usr.medtime = 1
//						usr.rest = 0
//						usr.move = 1
//						usr.icon_state = ""
//						sleep(100)
//						usr.meditate = 0
//						usr.medtime = 0
//
//				else
//					usr << "<b>You begin training..."
//					usr.icon_state = "train"
//					usr.move = 0
//					usr.meditate = 1
//					usr.meditate()
//





//mob
//	verb
//		Rest()
//			set category = "Training"
//			if(usr.stamina <= 99)
//				if(usr.meditate == 1)
//					usr << "You must first stop training!"
//				if(usr.rest == 1)
//					usr << "You are currently resting already!"
//				if(usr.rest == 0)
//					usr.rest = 1
//					icon_state="meditate"
//					usr << "You sit down and rest."
//					sleep(30)
//					usr.stamina += 100
//					icon_state=""
//					usr.rest = 0
//					..()
//			else
//				usr << "You are rested enough!"




//mob/verb/Donate()
//	set category = "Communication"
//	set name = "BUY POWER"
//	switch(input("What type of Boost?", "Power-Boost!", text) in list ("Skills","Power-----Max Powerlevel times 2","Massive Power-----Max Powerlevel times 3", "Immortal Power-----Max Powerlevel times 4", "God Power-----Temporary GM status", "Donate for free"))
//		if("Skills")
//			if(usr.client.PayDimes(10,"Kujila"))
//				usr.contents += new/obj/spiritbomb
//				usr.contents += new/obj/Kamehameha
//				usr.contents += new/obj/BigBang
//				usr.contents += new/obj/worldscan
//				usr.contents += new/obj/uniscan
//
//				usr.contents += new/obj/wrap
//				usr.contents += new/obj/kiabsorb
//				usr.contents += new/obj/regen
//				usr.contents += new/obj/uniscan
//				usr.contents += new/obj/bukujutsu
//				usr.contents += new/obj/aura
//				usr.contents += new/obj/Kaioken
//				usr.contents += new/obj/focus
//				usr.contents += new/obj/telepath
//				usr.contents += new/obj/kienzan
//				usr.contents += new/obj/it
//				world << "<i><font face = Arial><font color = silver>A giant light surrounds [usr.name].."
//
//			else
//				usr << "<b>You need 10 dimes."
//		if("Power-----Max Powerlevel times 2")
//			if(usr.client.PayDimes(20,"Kujila"))
//				usr.maxpowerlevel = usr.maxpowerlevel * 2
//				world << "<i><font face = Arial><font color = silver>A giant light surrounds [usr.name].."
//
//			else
//				usr << "<b>You need 20 dimes."
//		if("Massive Power-----Max Powerlevel times 3")
//			if(usr.client.PayDimes(55,"Kujila"))
//				usr.maxpowerlevel = usr.maxpowerlevel * 3
//				world << "<i><font face = Arial><font color = silver>A giant <font color = red>RED<font color = white> light surrounds [usr.name].."
//
//			else
//				usr << "<b>You need 55 dimes."
//		if("Immortal Power-----Max Powerlevel times 4")
//			if(usr.client.PayDimes(100,"Kujila"))
//				usr.maxpowerlevel = usr.maxpowerlevel * 4
//				world << "<i><font face = Arial><font color = silver>A giant <font color = yellow>INTENSE<font color = white> light surrounds [usr.name].."
//
//			else
//				usr << "<b>You need 100 dimes."
//
//		if("God Power-----Temporary GM status")
//			alert("Note ---  If you buy this, you will have acess to most GM commands,  once you logout however, you DO-NOT keep your GM powers!  THIS IS A ONE-TIME USE ONLY THING!")
//			if(usr.client.PayDimes(250,"Kujila"))
//				src.verbs += /mob/Admin/verb/PowerBoost
//				src.verbs += /mob/Admin/verb/GiveSSJ
//				src.verbs += /mob/Admin/verb/Admin_Who
//				src.verbs += /mob/Admin/verb/Special_Announce
//				src.verbs += /mob/Admin/verb/AdminTeleport
//				src.verbs += /mob/Admin/verb/AdminKill
//				src.verbs += /mob/Admin/verb/Summon
//				src.verbs += /mob/Admin/verb/Boot
//				src.verbs += /mob/Admin/verb/Rename
//				src.verbs += /mob/Admin/verb/Restore
//				src.verbs += /mob/Admin/verb/Create
//				src.verbs += /mob/Admin/verb/Revive
//				src.verbs += /mob/Admin/verb/Edit
//				src.verbs += /mob/Admin/verb/Restore
//				src.verbs += /mob/Admin/verb/Delete
//				src.verbs += /mob/Admin/verb/Reboot
//				usr.gm = 1
//				src.gm = 1
//				world << "<i><font face = Arial><font color = silver><font color = yellow><font color = white>The earth trembles under the mighty god [usr.name].."
//
//
//			else
//				usr << "<b>You need 250 dimes."
//
//		if("Donate for free")
//			if(usr.client.PayDimes(10,"Kujila"))
//				world << "Kujila: [usr.name] is the best person here! "
//
//			else
//				usr << "<b>You need 10 dimes."



mob
	verb
		Say(msg as text)
			set category = "Communication"
			if(usr.talk == 1)
				view(6) << "<font size = 5>{<IMG CLASS=icon SRC=\ref[usr.faceicon]>}<font size = 2> [usr]<font color=white> says: <tt>[msg]</tt>"
			else
				usr.powerlevel += 0


		//NewbieChat(msg as text)
			//set category = "Communication"
			//set name = "Newbie"
			//world <<"<font color = red>{{<font color = white>Newbie<font color = red>}}<font color = blue><tt>{{<font color = red>[usr]<font color = blue>}}<font color = white> : [Safe_Guard(msg)]"

		OOC(msg as text)
			set category = "Communication"
			if(src.normalguy == 0)
				if(usr.admin == 1||src.admin == 1)
					if(usr.gm == 0||src.gm == 0)
						world << "<font color = lime>--<font color = yellow>Admin<font color = lime>--<font color = red><tt>-- <font color = lime>[usr]<font color = red>--<font color = white> OOCs:<font color = yellow> [msg]"

				if(usr.admin == 0||src.admin == 0)
					if(usr.gm == 1|src.gm == 1)
						world << "<font color = teal>--<font color = white>GM<font color = teal>--<font color = green><tt>--<font color = red>[usr]<font color = green>--<font color = white> OOCs:<font color = red> [msg]"
				if(usr.mod == 1)
					world << "<font color = teal>--<font color = white>MODERATOR<font color = teal>--<font color = green><tt>--<font color = blue>[usr]<font color = green>--<font color = blue> : [Safe_Guard(msg)]"



			else
				world << "<font color = teal>--<font color = white>OOC<font color = teal>--<font color = green><tt>--<font color = red>[usr]<font color = green>--<font color = white> : [Safe_Guard(msg)]"



		RolePlay(msg as text)
			set category = "Communication"
			if(usr.talk == 1)
				world << "**<font color = lime><tt>[usr] [Safe_Guard(msg)]</tt><font color = white>**"
			else
				usr.powerlevel += 0

		//AuraOn(mob/M in world)
			//set category = "Fighting"
			//set name = "Aura On"
			//usr.underlays +='whiteaura.dmi'

		//AuraOff(mob/M in world)
			//set category = "Fighting"
			//set name = "Aura Off"
			//usr.underlays -= 'whiteaura.dmi'



		//UnMajin(mob/M in oview(6))
			//set category = "Fighting"
			//if(M.majined == 1)

				//M.name = M.oname
				//M.majined = 0
				//M.Die()
				//sleep(1)
				//usr.majin = 0
				//usr:verbs -= /mob/verb/UnMajin

			//else
				//usr << "They have not been Majined!"


		//Majin(mob/M in oview(1))
			//set category = "Fighting"
			//if(M.powerlevel <= M.maxpowerlevel)
				//if(M.powerlevel < usr.powerlevel)
					//if(usr.majin == 0)
						//usr << "You have successfully Majined [M.name]!"
						//M.oname = M.name
						//sleep(1)
						//M.name = "Majin [M.name]"
						//M << "You feel like your body has been taken over!"
						//M:verbs -= /mob/verb/Say
						//M:verbs -= /mob/verb/OOC
						//M:verbs -= /mob/verb/WorldTalk
						//M:verbs -= /mob/verb/Emote
						//M:verbs -= /mob/verb/WorldEmote
						//M.majined = 1
						//usr:verbs += /mob/verb/UnMajin
					//else
						//usr << "You have Majined someone already!"
				//else
					//usr << "They are stronger than you!"
			//else
				//usr << "They are not weakened!"


		Who()
			set category = "Communication"
			for(var/mob/characters/M in world)
				if(M.plarper == 1)
					usr << "[M.prefix] <b><u><font color = blue>[M.name]<font color = white></u></b>[M.suffix]<font color = red> [M.title]<font color = white> ([M.key])"
					usr.counter += 1
				if(M.plarper == 0)
					usr.counter += 0
			usr << "<br><u>Players Online</u>: <b>[counter]"
			usr.counter = 0

//		Credits()
//			set category = "Communication"
//			usr<<browse(HtmlLayout())


mob
	verb
		drop_gold()
			set category = "Communication"
			set name = "Drop Zenni"
			var/dropgold = input("How much you want to drop?","Drop Gold",) as num
			if(dropgold<=0)
				usr << "You have to drop ATLEAST 1 zenni!"
				return
			if(dropgold>usr:zenni)
				usr << "You dont have that much zenni to drop."
				return
			else
				var/O = new /obj/goldbag(usr.loc)
				O:zenni = dropgold
				usr.zenni -= dropgold
				usr << "You drop  <B>[dropgold]</b> zenni"
				view(6) << "[usr] drops <b>[dropgold] zenni."
				return

obj/goldbag
	name="Gold Bag"
	icon='gold.dmi'
	verb
		Get()
			set src in oview(0)
			usr << "You get <b>[src.zenni]</b> zenni."
			usr:zenni += src.zenni
			del(src)
mob
	verb
//		Befriend(mob/characters/M in oview(6))
//			set name = "Befriend"
//			set category = "Communication"
//			if(usr.befriend == null)
//				if(M.move == 1)
//					switch(input("Are you sure you want to befriend him? You can only befriend one person.","Befriend",text) in list ("Yes","No"))
//						if("Yes")
//							usr.befriend = M.name
//							M << "[usr] has befriended you!"
//			else
//				usr << "You have befriended already."
//
//
//		HelpBook()
//			set category = "Communication"
//			set name = "Help Book"
//			switch(input("What topic do you wish to learn about?" , "Book of Knowlage", text) in list ("Skills","Names","How do I...","FAQs","Rules"))
//				if("Skills")
//					alert("Here are the following natural skills you learn:")
//					alert("Flight (Bukujutsu): 100 max powerlevel")
//					alert("Power Up: 375 max powerlevel")
//					alert("Focus: 425 max powerlevel")
//				if("Names")
//					alert("Use whatever you want, just no profane names.")
//				if("How do I...")
//					alert("How do I...")
//					alert("Power Up?: Learn it")
//					alert("Go SSJ?: read the notice where you start out at...")
//					alert("Fly?: 100 max powerlevel")
//					alert("Become a GM?: You don't.")
//					alert("Change my face icon?: You can only do that at start")
//					alert("Get legendary?: You have a 1/1000 chance of getting it")
//				if("FAQs")
//					alert("Currently being worked on.")
//				if("Rules")
//
//					alert("Rules:")
//					alert("The GMs, at any time, can alter, change, or view your statistics/name.")
//					alert("You must have a capital letter in your name, or else it will be punishable by an altering or changing of a name.")
//					alert("You can not have any numbers in your name, unless its part of an Android (Android 17, Number 17, No. 17)")
//					alert("If you do abuse a bug, The GMs can alter, change, or ban you. Do not hide bugs from GMs, because we will find out sooner of later. And when we do, and you dont tell us about it, we might remove that feature.")
//					alert("Do not ever use any racial slurs. That is automatically punishable by an IP BAN")
//					alert("Do not ever complain about 'LAG. Keep it to yourself.")
//					//alert("Do not bug Dracon on his hotmail account/MSN messenger (unless he says otherwise). He is extremely busy.")
//					//alert("Do not bug Dracon 'HOW DO I GET SSJ','CAN I BE A GM','CAN I HAVE A POWERBOOST/REBURSEMENT', etc. That is punishable by altering or changing of statistics, or a 'bitchslap'")
//					alert("Respect all GMs and their decisions.")
//					alert("If you do not like this game, dont complain about it. That just shows your ignorance.")
//					alert("IGNORANCE IS NOT AN EXCUSE")
					//alert("Maniack: On Ketchup Island, you must always be fuzzy")


//		Look(mob/characters/M in view(6))
//			set category = "Communication"
//			view(6) << "<font color = yellow><font color = red>[usr] looks at [M].<font color = yellow>*"
//			usr << "<font color = red><center>[M.name]</red></center>"
//			usr << "<font color = blue>Current Fighting Style: <IMG CLASS=icon SRC=\ref[usr.style]'> [M.stylename]"
//			usr << "<font color = blue>Special Attributes: He is a(n) [M.attribute]."
//			if(M.will >= 20 && M.honor >= 20 && M.purity >= 20)
//				usr << "<font color = blue>You sense a great hidden power in him."
//			if(M.powerlevel > usr.powerlevel)
//				usr << "<font color = blue>You sense that [M] is stronger than you."
//			if(M.powerlevel == usr.powerlevel)
//				usr << "<font color = blue>[M] has the same powerlevel as you."
//			if(M.powerlevel < usr.powerlevel)
//				usr << "<font color = blue>You sense that [M] is weaker than you."
//			if(usr.will >= 20 && usr.honor >= 20 && usr.purity >= 20)
//				usr << "<font color = blue>You sense that [M] is at [num2text(M.powerlevel,100)]."
//			usr << "<font color = blue>He seems to be a [M.race]."
//			usr << "<font color = blue>They appear to be [M.state]."
//			if(M.powerlevel >= M.maxpowerlevel)
//				usr << "<font color = silver><font face = Arial>You sense that [M] is at full power."
//			if(M.powerlevel < M.maxpowerlevel && M.powerlevel > (M.maxpowerlevel / 2))
//				usr << "<font color = silver><font face = Arial>You sense that [M] is less than his maximum power."
//			if(M.powerlevel <= (M.maxpowerlevel / 2) && M.powerlevel > (M.maxpowerlevel / 4))
//				usr << "<font color = silver><font face = Arial>You sense that [M] is hiding most of their power."
//			if(M.powerlevel <= (M.maxpowerlevel / 4) && M.powerlevel > (M.maxpowerlevel / 8))
//				usr << "<font color = silver><font face = Arial>You sense that [M] is hiding almost all of his power."
//			if(M.powerlevel <= (M.maxpowerlevel / 8))
//				usr << "<font color = silver><font face = Arial>You sense that [M] has compeletly hidden their power."
//			usr << "<font color = black><center>------------------------"
//			usr << "<font color = blue><center>(OOC Information)"
//			usr << "<font color = blue><center>[M]'s Key: [M.key]"
//			if(M.key == "Kujila")
//				usr << "<font color = red><center><i><u>Kujila is the master Admin!."
//			usr << "<font color = black><center>------------------------"




mob
	store
		newbie
			icon = 'mobs.dmi'
			icon_state = "newbie"
			name = "A fecking newbie"
			race = "Newbie"
			stylename = "Pooz"
			npc = 1
			key = "None (NPC)"
			verb
				Talk()
					set src in oview(1)
					set category = "Communication"
					alert("hi hi im a newbie and plz plz i want to be a gm plz come on im wearing my dbz jammies and my super thayiaman cape because i want to be just like thaiyaman because im a newbie plz plz ur a gm can i b a gm plz plz end if you dont let me im gonna tell my brotha on you and youll be sorry plz plz wanna buy my game its actually dragonball gt genesis except i added piccolo and now its called dragonball im a faggot because its my game now i just copied the icons and coding from dracon because im a faggot and i took his game and i told all my gay nerdy friends that it was mine")
					alert("(note: This is just humor, it was intended to make fun of the newbies =P, especially the people who copied my game (dont get all fussy(Maniack: Did you say fuzzy?)...no))")
					switch(input("PLZ buy my sheet", "Newbie", text) in list ("A black bean panted blue", "Maniacks buttered toast, without the butter", "The newbies game - Dragonball GT - Im a faggot"))
						if("A black bean panted blue")
							usr << "<b><u>No its mine get out of here plz plz i wanna be a gm"
						if("Maniacks buttered toast, without the butter")
							usr << "<b><u>BUTTERED TOAST!!!"
						if("The newbies game - Dragonball GT - Im a faggot")
							usr << "<b><u>BALLTHS"





mob
	tester
		dummy1
			icon = 'male.dmi'
			icon_state = "sparstand"
			powerlevel = 100
			maxpowerlevel = 100
			blocking = 0
			ko = 0
			alignment = "Good"
			npc = 1
			dead = 0
			spar = 1

		dummy2
			icon = 'male.dmi'
			icon_state = "sparblock"
			powerlevel = 100
			maxpowerlevel = 100
			blocking = 1
			npc = 1
			ko = 0
			alignment = "Good"
			spar = 1
mob
	bubb
		bubbles
			name = "Bubbles the Monkey"
			icon = 'mobs.dmi'
			npc = 1
			icon_state = "bubbles"
mob
	kingkai2
		name = "King Kaio"
		icon = 'mobs.dmi'
		npc = 1
		maxpowerlevel = "500000"
		powerlevel = "500000"
		icon_state = "northkaio"
		bubbles=0
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Greetings!  I am King Kai, I will now wisk you away back to Earth! Bye!")
				if(usr.level >= 25)
					if(usr.itlearn == null)
						usr.contents += new /obj/it
						usr << "<b>Before you leave, I will teach you Instant Transmission."
						usr.itlearn = 1

				usr.loc=locate(34,137,13)
				usr << sound('chocofarm.mid')
				usr.talky = 0
				usr.overlays -= 'halo.dmi'
				usr.overlays -= /obj/halo
				usr.overlays -= 'halo.dmi'
				usr.overlays -= /obj/halo
				usr.overlays -= 'halo.dmi'
				usr.overlays -= /obj/halo
				usr.dead = 0

mob
	tester
		kingkai
			name = "North Kaio"
			icon = 'mobs.dmi'
			npc = 1
			maxpowerlevel = "500000"
			powerlevel = "500000"
			icon_state = "northkaio"
			bubbles=0
			verb
				Advanced_Training()
					set name = "Advanced Training"
					set category = "Training"
					set src in oview(1)
					if(usr.maxpowerlevel <= 10000)
						usr << "<b>You are not strong enough."
					if(usr.maxpowerlevel > 10000)
						switch(input("Are yous sure?  Advanced is for experienced fighters only!", "King Kai", text) in list ( "Yes, I'm sure", "Nevermind"))
							if("Yes, I'm sure")
								alert("Very well, I shall sned you to Kaio-shin,..")
								alert("Remember, I am the only one who can send you back to Earth...")
								usr.loc=locate(21,114,10)
								usr.icon_state = ""
								usr.density = 1
								usr.flight = 0
							if("Nevermind")
								alert("Ask me again if you think you can handle it.")

				Train()
					set name = "Training"
					set category = "Training"
					set src in oview(1)
					if(usr.talky == null||usr.talky == 0)
						alert("Greetings, I am North Kaio")
						alert("You will now need to train until you have two times your maximum power. It may take a long time, but you cannot return just in a snap of a finger.")
						usr.talky = 1


				Return_To_Earth()
					set name = "Return To Earth"
					set category = "Training"
					set src in oview(1)
					if(usr.talky == 0||usr.talk == null)
						usr << "<b>Talk to me, first."
					if(usr.talky == 1)
						if(usr.maxpowerlevel >= usr.trainpl)
							usr << "<b>You may now return to earth!"
							if(usr.powerlevel >= 2500)
								if(usr.kaiolearn == null)
									usr.contents += new /obj/Kaioken
									usr << "<b>Before you leave, I will teach you Kaioken."
									usr.kaiolearn = 1
									usr.kaioken = 0

							if(usr.powerlevel >= 25000)
								if(usr.spiritlearn == null)
									usr.contents += new /obj/spiritbomb
									usr << "<b>Before you leave, I will teach you Spirit Bomb."
									usr.spiritlearn = 1
									usr.kame = 0
							if(usr.powerlevel >= 100000)
								if(usr.itlearn == null)
									usr.contents += new /obj/it
									usr << "<b>Before you leave, I will teach you Instant Transmission."
									usr.itlearn = 1
							usr.loc=locate(34,137,13)
							usr << sound('chocofarm.mid')
							usr.talky = 0
							usr.overlays -= 'halo.dmi'
							usr.overlays -= /obj/halo
							usr.overlays -= 'halo.dmi'
							usr.overlays -= /obj/halo
							usr.overlays -= 'halo.dmi'
							usr.overlays -= /obj/halo
							usr.dead = 0
						else
							usr << "<b>You need to train to [usr.trainpl] powerlevel."


mob
	other
		ache
			icon = 'mobs.dmi'
			icon_state = "ache"
			powerlevel = 5
			npc = 1
			maxpowerlevel = 7
			race = "Human-jin"
			verb
				Talk()
					set category = "Communication"
					set src in oview(3)
					alert("Welcome to blue Acres! If you want to buy a place of land, contact Dracon at draconstrife@hotmail.com")

					alert("Land is 1,000 zenni a space, you must buy atleast a 10x10 grid.")

mob
	melp
		Shopkeeper2
			icon = 'mobs.dmi'
			icon_state = "helperthree"
			name = "Shop Keeper"
			npc = 1
			powerlevel = 5
			maxpowerlevel = 7
			race = "Namek"
			verb
				Buy()
					set src in oview(3)
					set category = "Communication"
					switch(input("Hello! What do you wish to buy?", "Shopkeeper",text) in list ("Orange Gi","Blue Underclothing","Class IV Scouter"))
						if("Orange Gi")
							if(usr.zenni <= 149)
								usr << "<b>You need 150 zenni!"
							if(usr.zenni >= 150)
								usr << "<b>You get a Orange Gi!"
								usr.contents += new /obj/orangegi
								usr.zenni -= 150

						if("Blue Underclothing")
							if(usr.zenni <= 149)
								usr << "<b>You need 150 zenni!"
							if(usr.zenni >= 150)
								usr << "<b>You get a Orange Gi!"
								usr.contents += new /obj/blueunder
								usr.zenni -= 150

						if("Class IV Scouter")
							if(usr.zenni <= 9999)
								usr << "<b>You need 10000 zenni!"
							if(usr.zenni >= 10000)
								usr << "<b>You get a Orange Gi!"
								usr.contents += new /obj/yellow_scouter
								usr.zenni -= 10000
mob
	melp

		Shopkeeper3
			icon = 'male.dmi'
			name = "Shop Keeper"
			npc = 1
			powerlevel = 5
			maxpowerlevel = 7
			race = "Human"
			verb
				Buy()
					set src in oview(3)
					set category = "Communication"
					switch(input("Hello! What do you wish to buy?", "Shopkeeper",text) in list ("Potion=250 Zenni","Hi-Potion=1000 Zenni", "Nothing"))
						if("Potion=250 Zenni")
							if(usr.zenni <= 249)
								usr << "<b>You need 250 zenni!"
							if(usr.zenni >= 250)
								usr << "<b>You get a Potion!"
								usr.contents += new /obj/potion
								usr.zenni -= 250
						if("Hi-Potion=1000 Zenni")
							if(usr.zenni <= 999)
								usr << "<b>You need 1000 zenni!"
							if(usr.zenni >= 1000)
								usr << "<b>You get a Hi-Potion!"
								usr.contents += new /obj/hipotion
								usr.zenni -= 1000
						if("Nothing")
							usr << "<b>Okay, come back soon!</b>"


mob
	melp
		Shopkeeper
			icon = 'mobs.dmi'
			icon_state = "store"
			name = "Shop Keeper"
			npc = 1
			powerlevel = 5
			maxpowerlevel = 7
			race = "Changling"
			verb
				Buy()
					set src in oview(3)
					set category = "Communication"
					switch(input("Hello! What do you wish to buy?", "Shopkeeper",text) in list ("Black Gi","Blue Underclothing","Black Underclothing","Turben","Cape","Namek Gi","White Boots and Gloves","Boxing Gloves","Class I Scouter","Class II Scouter","Class III Scouter", "Senzu Bean","Elite Saiyajin Armor", "Elite Saiyajin Armor (Black)","Elite Saiyajin Armor (Blue)","Royal Saiyajin Armor", "Saiyajin Armor"))
						if("Black Gi")
							if(usr.zenni <= 149)
								usr << "<b>You need 150 zenni!"
							if(usr.zenni >= 150)
								usr << "<b>You get a Black Gi!"
								usr.contents += new /obj/blackgi
								usr.zenni -= 150
						if("Blue Underclothing")
							if(usr.zenni <= 49)
								usr << "<b>You need 50 zenni!"
							if(usr.zenni >= 50)
								usr << "<b>You get a Blue Underclothing!"
								usr.contents += new /obj/blueunder
								usr.zenni -= 50
						if("Black Underclothing")
							if(usr.zenni <= 49)
								usr << "<b>You need 50 zenni!"
							if(usr.zenni >= 50)
								usr << "<b>You get a Black Underclothing!"
								usr.contents += new /obj/blackunder
								usr.zenni -= 50
						if("White Boots and Gloves")
							if(usr.zenni <= 49)
								usr << "<b>You need 50 zenni!"
							if(usr.zenni >= 50)
								usr << "<b>You get White Boots and Gloves!"
								usr.contents += new /obj/bootglove
								usr.zenni -= 50
						if("Boxing Gloves")
							if(usr.zenni <= 99)
								usr << "<b>You need 100 zenni!"
							if(usr.zenni >= 100)
								usr << "<b>You get Boxing Gloves!"
								usr.contents += new /obj/boxingglove
								usr.zenni -= 100
						if("Class I Scouter")
							if(usr.zenni <= 1999)
								usr << "<b>You need 2000 zenni!"
							if(usr.zenni >= 2000)
								usr << "<b>You get Class I Scouter!"
								usr.contents += new /obj/blue_scouter
								usr.zenni -= 2000
						if("Class II Scouter")
							if(usr.zenni <= 3999)
								usr << "<b>You need 4000 zenni!"
							if(usr.zenni >= 4000)
								usr << "<b>You get Class II Scouter!"
								usr.contents += new /obj/red_scouter
								usr.zenni -= 4000
						if("Class III Scouter")
							if(usr.zenni <= 7999)
								usr << "<b>You need 8000 zenni!"
							if(usr.zenni >= 8000)
								usr << "<b>You get Class III Scouter!"
								usr.contents += new /obj/green_scouter
								usr.zenni -= 8000

						if("Turben")
							if(usr.zenni <= 499)
								usr << "<b>You need 500 zenni!"
							if(usr.zenni >= 500)
								usr << "<b>You get a Turben!"
								usr.contents += new /obj/turben
								usr.zenni -= 500

						if("Cape")
							if(usr.zenni <= 499)
								usr << "<b>You need 500 zenni!"
							if(usr.zenni >= 500)
								usr << "<b>You get a Cape!"
								usr.contents += new /obj/cape
								usr.zenni -= 500


						if("Namek Gi")
							if(usr.zenni <= 499)
								usr << "<b>You need 500 zenni!"
							if(usr.zenni >= 500)
								usr << "<b>You get a Cape!"
								usr.contents += new /obj/namekgi
								usr.zenni -= 500

						if("Senzu Bean")
							if(usr.zenni <= 4999)
								usr << "<b>You need 5000 zenni!"
							if(usr.zenni >= 5000)
								usr << "<b>You get a Senzu Bean!"
								usr.contents += new /obj/senzu
								usr.zenni -= 5000
						if("Saiyajin Armor")
							if(usr.zenni < 2000)
								usr << "<b>You need 2000 zenni!"
							if(usr.zenni >= 2000)
								usr << "<b>You get a Saiya-jin Armor!"
								usr.contents += new /obj/saiyanarmor
								usr.zenni -= 2000
						if("Elite Saiyajin Armor")
							if(usr.zenni < 3000)
								usr << "<b>You need 3000 zenni!"
							if(usr.zenni >= 3000)
								usr << "<b>You get a Elite Saiya-jin Armor!"
								usr.contents += new /obj/elitesaiyanarmor
								usr.zenni -= 3000
						if("Royal Saiyajin Armor")
							if(usr.zenni < 4500)
								usr << "<b>You need 4500 zenni!"
							if(usr.zenni >= 4500)
								usr << "<b>You get a Elite Saiya-jin Armor!"
								usr.contents += new /obj/royalsaiyan
								usr.zenni -= 4500
						if("Elite Saiyajin Armor (Blue)")
							if(usr.zenni < 3000)
								usr << "<b>You need 3000 zenni!"
							if(usr.zenni >= 3000)
								usr << "<b>You get a Elite Saiya-jin Armor!"
								usr.contents += new /obj/blueelite
								usr.zenni -= 3000
						if("Elite Saiyajin Armor (Black)")
							if(usr.zenni < 3000)
								usr << "<b>You need 3000 zenni!"
							if(usr.zenni >= 3000)
								usr << "<b>You get a Elite Saiya-jin Armor!"
								usr.contents += new /obj/blackelite
								usr.zenni -= 3000

mob
	InnKeeper
		name = "Inn Keeper"
		icon = 'mobs.dmi'
		icon_state = "master"
		verb
			Stay()
				set src in oview(3)
				set category = "Communication"
				switch(input("Hello! Would you like to stay at this Inn?  It's 100 Zenni.", "Innkeeper",text) in list ("Yes", "No"))
					if("Yes")
						if(usr.zenni < 99)
							usr << "<b>You need 100 zenni!"
						if(usr.zenni >= 100)
							usr << "<b>Enjoy your stay!"
							usr.zenni -= 100
							usr.loc=locate(115,45,3)
							usr.icon_state = "meditate"
							usr << sound('sleep.mid')
							sleep(70)
							usr.loc=locate(54,134,13)
							usr.icon_state = ""
							usr << sound('chocofarm.mid')
							usr.HP = usr.MAXHP
							usr << "<b>How was your night?"
					if("No")
						usr << "<b>Fine, suit yourself!"
	InnKeeperFOUR
		name = "Inn Keeper"
		icon = 'mobs.dmi'
		icon_state = "master"
		verb
			Stay()
				set src in oview(3)
				set category = "Communication"
				switch(input("Hello! Would you like to stay at this Inn?  It's 125 Zenni.", "Innkeeper",text) in list ("Yes", "No"))
					if("Yes")
						if(usr.zenni < 124)
							usr << "<b>You need 125 zenni!"
						if(usr.zenni >= 125)
							usr << "<b>Enjoy your stay!"
							usr.zenni -= 125
							usr.loc=locate(115,45,3)
							usr.icon_state = "meditate"
							usr << sound('sleep.mid')
							sleep(70)
							usr.loc=locate(119,95,13)
							usr.icon_state = ""
							usr << sound('chocofarm.mid')
							usr.HP = usr.MAXHP
							usr << "<b>How was your night?"
					if("No")
						usr << "<b>Fine, suit yourself!"

	BoatKeeperONE
		name = "Boat Renter"
		icon = 'mobs.dmi'
		icon_state = "Boatz"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Hello there, young un'!  Iv'e been gettin' a lot of business now that the bridge is out, heh heh...")
				alert("Er,...All of my good boats are already resnted out,...but I think I have some rafts out back!")
				alert("I'll let ya' rent one, for,....herm, let's see...1000 Zenni sounds like a fair price!  Yes, for 1000 Zenni!")
				switch(input("Do you wish to rent a raft for 1000 Zenni?", "Boat Renter",text) in list ("Yes", "No"))
					if("Yes")
						if(usr.zenni < 999)
							usr << "<b>You need 1000 zenni!"
						if(usr.zenni >= 1000)
							alert("My brother runs a boat renting service on the other island, heh heh,...So if ya' ever do need back, talk to him!  He don't charge like I do though, heh heh heh heh....")
							usr << "<b>Enjoy your raft, heh heh..."
							usr.zenni -= 1000
							usr.loc=locate(61,55,13)
							usr.icon_state = ""
							usr << "<b>You rode the raft..."
					if("No")
						usr << "<b>Fine, suit yourself!"

	BoatKeeperTWO
		name = "Boat Renter"
		icon = 'mobs.dmi'
		icon_state = "Boatz2"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Hey there, do you want to rent a raft to go back to the other islands?  I only charge 100 zenni, unlike my greedy brother who's price gouging,...")
				switch(input("Do you wish to rent a raft for 100 Zenni?", "Boat Renter",text) in list ("Yes", "No"))
					if("Yes")
						if(usr.zenni < 99)
							usr << "<b>You need 100 zenni!"
						if(usr.zenni >= 100)
							alert("Enjoy!")
							usr << "<b>Have a safe trip!"
							usr.zenni -= 100
							usr.loc=locate(62,67,13)
							usr.icon_state = ""
							usr << "<b>You rode the raft..."
					if("No")
						usr << "<b>Fine, suit yourself!"
	InnKeeperTHREE
		name = "Inn Keeper"
		icon = 'mobs.dmi'
		icon_state = "helper two"
		verb
			Stay()
				set src in oview(3)
				set category = "Communication"
				switch(input("Hello! Would you like to stay at my fine Inn?  It's 100 Zenni.", "Innkeeper",text) in list ("Yes", "No"))
					if("Yes")
						if(usr.zenni < 99)
							usr << "<b>You need 100 zenni!"
						if(usr.zenni >= 100)
							usr << "<b>Enjoy your night!"
							usr.zenni -= 100
							usr.loc=locate(115,45,3)
							usr.icon_state = "meditate"
							usr << sound('sleep.mid')
							sleep(70)
							usr.loc=locate(16,75,13)
							usr.icon_state = ""
							usr << sound('townmusic.mid')
							usr.HP = usr.MAXHP
							usr << "<b>I hope you enjoyed your stay!  Come again!"
					if("No")
						usr << "<b>Fine, suit yourself!"
	InnKeeperTWO
		name = "Inn Keeper"
		icon = 'mobs.dmi'
		icon_state = "helper two"
		verb
			Stay()
				set src in oview(3)
				set category = "Communication"
				switch(input("Hello! Would you like to stay at this Inn?  It's 75 Zenni.", "Innkeeper",text) in list ("Yes", "No"))
					if("Yes")
						if(usr.zenni < 74)
							usr << "<b>You need 75 zenni!"
						if(usr.zenni >= 75)
							usr << "<b>Enjoy your night!"
							usr.zenni -= 75
							usr.loc=locate(115,45,3)
							usr.icon_state = "meditate"
							usr << sound('sleep.mid')
							sleep(70)
							usr.loc=locate(94,97,13)
							usr.icon_state = ""
							usr << sound('Ff3town.mid')
							usr.HP = usr.MAXHP
							usr << "<b>Was your night enjoyable?"
					if("No")
						usr << "<b>If you change your mind, be sure to stop by!!"


mob
	other
		Maniack
			icon = 'maniack.dmi'
			icon_state = ""
			npc = 1
			powerlevel = 35000000
			maxpowerlevel = 50000000
			race = "Buttered 'AAA' Android"
			verb
				Talk()
					set category = "Communication"
					set src in oview(3)
					alert("Yarrrr!!! Welcome to the NEW KETCHUP ISLAND! Make yerself at home, and watch the grass fuzzy!")
					alert("If yeh would like some buttered toast I could give yeh some.. and check out meh new item.. GRAVY!")
					alert("Whats new on Ketchup Island? Go see fer yerself! FOLLOW THE GREY ROADS FECKA! :D")
				Ask()
					set category = "Communication"
					set src in oview(3)
					switch(input("Comon, out with eet! What do yeh want?", "Ask Manerk!") in list ("Can I have some buttered toast?", "Can I have some GRAVY?", "Could you break dance for meh?", "Tell me yer wisdom wise one!"))
						if("Can I have some buttered toast?")
							alert("Maniack: Hmmm seems like a plan.. but I want you to think really hard and answer me this question...")
							alert("ARE YOU A NEWBIE???!?!?!?!?")
							switch(input("ARE YOU A NEWBIE???!?!?!?!?", "Ask Manerk!") in list ("Of course not!", "Yeah, why?"))
								if("Of course not!")
									alert("Okie dokie.. one mer question befer yeh get yer buttered toast.. Do you want to be a GM?")
									switch(input("Do you want to be a GM?", "Ask Manerk!") in list ("HELL YES!", "No thanks, can I have my buttered toast?"))
										if("HELL YES!")
											alert("Maniack: YER A NEWBIE! GAWD I HATE IGNORANT NEWBIES!!!!!!")
											usr <<"<font color = red>Maniack's eyes go red and his muscles bulge up with rage!"
											flick("maniackpower",src)
											sleep(18)
											usr<<"Maniack punches you right in the face causing you immediate death!!!!"
											usr.powerlevel = 0
											usr.Die()
											world <<"<font color = red>(Ketchup Island) Maniack: [usr] is a newbie! NO BUTTERED TOAST FER NEWBIES! GAHHHH!!!"
										if("No thanks, can I have my buttered toast?")
											alert("Ye have passed meh test! Here be yer buttered toast!!!")
											usr<<"You get buttered toast! (Yay!)"
											usr.contents += new /obj/maniack/butteredtoast
											world <<"<font color = red>(Ketchup Island) Maniack: [usr] isnt a newbie so [usr] is meh buddy and geets serm buttered toast!"
								if("Yeah, why?")
									alert(">Maniack: YER A NEWBIE! GAWD I HATE IGNORANT NEWBIES!!!!!!")
									usr <<"<font color = red>Maniack's eyes go red and his muscles bulge up with rage!"
									flick("maniackpower",src)
									sleep(18)
									usr<<"Maniack punches you right in the face causing you immediate death!!!!"
									usr.powerlevel = 0
									usr.Die()
									world <<"<font color = red>(Ketchup Island) Maniack: [usr] is a newbie! NO GRAVY FER NEWBIES! GAHHHH!!!"
						if("Can I have some GRAVY?")
							alert("Maniack: Hmmm seems like a plan.. but I want you to think really hard and answer me this question...")
							alert("ARE YOU A NEWBIE???!?!?!?!?")
							switch(input("ARE YOU A NEWBIE???!?!?!?!?", "Ask Manerk!") in list ("Of course not!", "Yeah, why?"))
								if("Of course not!")
									alert("Okie dokie.. one mer question befer yeh get yer GRAVY.. Do you want to be a GM?")
									switch(input("Do you want to be a GM?", "Ask Manerk!") in list ("HELL YES!", "No thanks, can I have my GRAVY?"))
										if("HELL YES!")
											alert("Maniack: YER A NEWBIE! GAWD I HATE IGNORANT NEWBIES!!!!!!")
											usr <<"<font color = red>Maniack's eyes go red and his muscles bulge up with rage!"
											flick("maniackpower",src)
											sleep(18)
											usr<<"Maniack punches you right in the face causing you immediate death!!!!"
											usr.powerlevel = 0
											usr.Die()
											world <<"<font color = red>(Ketchup Island) Maniack: [usr] is a newbie! NO GRAVY FER NEWBIES! GAHHHH!!!"
										if("No thanks, can I have my GRAVY?")
											alert("Ye have passed meh test! Here be yer GRAVY!!!")
											usr<<"You get buttered toast! (Yay!)"
											usr.contents += new /obj/maniack/GRAVY
											world <<"<font color = red>(Ketchup Island) Maniack: [usr] isnt a newbie so [usr] is meh buddy and geets serm GRAVY!"
								if("Yeah, why?")
									alert("<Maniack: YER A NEWBIE! GAWD I HATE IGNORANT NEWBIES!!!!!!")
									usr <<"<font color = red>Maniack's eyes go red and his muscles bulge up with rage!"
									flick("maniackpower",src)
									sleep(18)
									usr<<"Maniack punches you right in the face causing you immediate death!!!!"
									usr.powerlevel = 0
									usr.Die()
									world <<"<font color = red>(Ketchup Island) Maniack: [usr] is a newbie! NO GRAVY FER NEWBIES! GAHHHH!!!"
						if("Tell me yer wisdom wise one!")
							usr.random= rand(1,11)
							if(usr.random == 1)
								alert("Maniack: Yeh can lead a chikin to water but eef eet clucks yer drownin!")
							if(usr.random == 2)
								alert("Maniack: How many times have yeh lost a quarter? Well.. *reaches behind yer head and pulls out a five dollar bill* here ees yer change! *Gives yeh a nickel*")
								usr.zenni += 5
							if(usr.random == 3)
								alert("Maniack: How can meh feet smell eef they dont have a nose?")
							if(usr.random == 4)
								alert("Maniack: When yeh close deh refrigerator, does the light stay on?")
							if(usr.random == 5)
								alert("Maniack: If this is Ketchup Island, where is the Mustard hidden?")
							if(usr.random == 6)
								alert("Maniack: NO ONE CAN BREAK DANCE LIKE MANERK! YEEEEEE HAWWW!!")
								flick("breakdance", src)
							if(usr.random == 7)
								alert("Maniack: Do you smell buttered toast?")
							if(usr.random == 8)
								alert("Maniack: Osama Bin Laden's goat gives him chubby..")
							if(usr.random == 9)
								alert("Maniack: Hey.. where the hell do I make meh buttered toast and gravy.. do you see a toaster? Looks like eet be a mystery..")
							if(usr.random == 10)
								alert("Maniack: Dracon may be deh brains but em deh fecking bronze!")
							if(usr.random == 11)
								alert("Maniack: Well butter meh up and call meh 'Charley'...")
						if("Could you break dance for meh?")
							alert("Maniack: Sure! But eet will cost yeh a nickel! I dance fer nickels!")
							switch(input("Dance fer nickels?", "Ketchup Island") in list ("Yeeeeee!", "Neeeee!"))
								if("Yeeeeee!")
									usr.zenni -= 5
									world <<"<font color = red>(Ketchup Island) Maniack: [usr] is paying meh to breakdance fer em! What a freak!"
									world << "<font color = red>[usr]:<b> Manerk is deh man!!!!"
									if(istype(src, /mob/other/Maniack))
										flick("breakdance", src)
										oview(20) <<"Uh oh, Manerk ees dancin again!!"
										src.icon_state = ""
					BunnyDance()

mob
	proc
		BunnyDance()
			for(var/mob/maniack/bunny/M in world)
				M.icon_state = "breakdance"




mob
	maniack
		chikin
			icon = 'chikin.dmi'
			icon_state = ""
			npc = 1
			powerlevel = 5000
			maxpowerlevel = 9999
			density = 1
			race = "Chikin"
			verb
				Catch()
					set src in oview(1)
					set category = "Manerk"
					usr <<"Yeh caught a chikin!"
					del(src)
					Move(usr)
					usr.verbs += /mob/maniack/chikin/verb/Drop_Chikin
				Drop_Chikin()
					set category = "Manerk"
					usr <<"Yeh drop a chikin!"
					new /mob/maniack/chikin(locate(usr.x+1,usr.y,usr.z))
					usr.verbs -= /mob/maniack/chikin/verb/Drop_Chikin
mob
	maniack
		bunny
			icon = 'bunny.dmi'
			icon_state = ""
			powerlevel = 5000
			npc = 1
			maxpowerlevel = 9999
			race = "Bunny"
			verb
				Catch()
					set src in oview(1)
					set category = "Manerk"
					usr <<"Yeh caught a bunny!"
					del(src)
					Move(usr)
					usr.verbs += /mob/maniack/bunny/verb/Drop_Bunny
				Drop_Bunny()
					set category = "Manerk"
					usr <<"Yeh drop a bunny!"
					new /mob/maniack/chikin(locate(usr.x+1,usr.y,usr.z))
					usr.verbs -= /mob/maniack/bunny/verb/Drop_Bunny

		verb
			BreakDance()
				set category = "Fighting"
				src<<"[usr] pulls out his sheet and begins to break dance!"
				flick("breakdance", usr)
		verb
			Hack()
				set category = "Fighting"
				usr.icon_state = "hack"
				view(6) <<"<b>[usr] startsa hackin'!!"
				var/meeb= input("What meeb?","Uh-Mee-Bah") in typesof(/mob)
				new meeb(locate(usr.x,usr.y-1,usr.z))
				usr.icon_state = ""
				view(30) << "<u><font face = ariel>[usr]: HACK A WHEEEZE!!!!!! <font face = Ariel>Plap plap plap plap!!!!!"
				view(6) << "<font color = red>Oh dear jeebs! [usr] has caffed up sumfin!"


mob
	other
		frieza
			icon = 'ChangeForm4.dmi'
			name = "Master Frieza"
			powerlevel = 100000
			maxpowerlevel = 10000000
			race = "Changling - Form 4"

		tapion
			icon = 'tapion.dmi'
			icon_state = "play"
			powerlevel = 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
			npc = 1
			maxpowerlevel = 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
			race = "Konac-sei-jin"
			name = "Tapion"
		master
			icon = 'mobs.dmi'
			icon_state = "master"
			npc = 1
			name = "Unknown"
			powerlevel = 1
			maxpowerlevel = 1
			name = "The Unknown"
		Kinjin
			icon = 'mobs.dmi'
			icon_state = "kinjin"
			powerlevel = 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
			npc = 1
			maxpowerlevel = 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
			race = "Unknown"
			name = "Kinjin"
			verb
				Decision()
					set src in oview(6)
					set category = "Communication"
					if(usr.alignment == "Good")
						usr << "<b>KINJIN:  For being good hearted, you may continue to Snake Way."
						sleep(15)
						usr << "<b>GOKU: Say hi to King Kai for me!!!</b>"
						sleep(10)
						usr.loc=locate(74,2,2)
					if(usr.alignment == "Evil")
						usr << "<b>KINJIN:  You evil fiend....you will now GOTO HELL!!!!</b>"
						sleep(15)
						usr << "<b>GOKU:  Wait!</b>"
						sleep(17)
						usr << "<b>KINJIN:  Yes, what Goku?!</b>"
						sleep(15)
						usr << "<b>GOKU:  I knew a fellow who was evil, but then changed his ways to good,.. I think that [usr] here can become good-hearted!!!</b>"
						sleep(10)
						usr << "<b>KINJIN:  What?!</b>"
						sleep(15)
						usr << "<b>GOKU:  Come on, please just give him a chance!</b>"
						sleep(17)
						usr << "<b>KINJIN:  Very Well, if you say so,....</b>"
						sleep(15)
						view(6) << "<b>Kinjin frowns and snaps his fingers as the evil [usr] is allowed to go to snakeway."
						usr.loc=locate(74,2,2)

		Dummy
			icon = 'mobs.dmi'
			icon_state = "dummy"
			race = "Dummy (Class I)"
			npc = 1
			name = "Class I Dummy"
			verb
				Train()
					set name = "Hit Dummy"
					set category = "Fighting"
					set desc = ".."
					set src in oview(1)
					usr << "<i><b>This isn't even a challenge!</b></i>"

mob/Login()
	if(src.name == "Dracon")
		if(src.key == "Dracon")
			src.loc=locate(77,77,1)
			src.move = 1
			src.ko = 0
			src.blocking = 0
			src.ptime = 0
			src.kiin = 0
			src.grav = 0
			src.tech = 0
			src.gainzenni = 0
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
		else
			src.name = "<b>Dracon/b>"
			src.loc=locate(77,77,1)
			src.move = 1
			src.ko = 0
			src.blocking = 0
			src.ptime = 0
			src.kiin = 0
			src.grav = 0
			src.tech = 0
			src.gainzenni = 0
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
	else
		..()


mob
	proc
		punchcheck()
			if(usr.training == 1)
				if(usr.stamina <= 0)
					usr << "<b>You are too tired!</b>"
					usr.stamina = 0
				if(usr.stamina >= 1)
					flick("sparfury", usr)
					usr.stamina -= (rand(1,5))
					usr.random = rand(1,2)
					if(usr.random == 2)
						usr.maxpowerlevel += (rand(1,5))
					else
						usr.powerlevel += 0
					sleep(15)
					usr.punchcheck()
			if(usr.training == 0)
				usr.powerlevel += 0

			else
				return

mob
	proc
		kickcheck()
			if(usr.training == 1)
				if(usr.stamina <= 0)
					usr << "<b>You are too tired!</b>"
					usr.stamina = 0
				if(usr.stamina >= 1)
					flick("sparkick", usr)
					usr.stamina -= (rand(1,5))
					usr.random = rand(1,2)
					if(usr.random == 2)
						usr.maxpowerlevel += (rand(1,5))
					else
						usr.powerlevel += 0
					sleep(15)
					usr.kickcheck()
			if(usr.training == 0)
				usr.powerlevel += 0

			else
				return



mob
	proc
		kicheck()
			if(usr.training == 1)
				if(usr.stamina <= 0)
					usr << "<b>You are too tired!</b>"
					usr.stamina = 0
				if(usr.stamina >= 1)
					flick("sparkifury", usr)
					usr.stamina -= (rand(1,7))
					usr.random = rand(1,2)
					if(usr.random == 2)
						usr.maxpowerlevel += (rand(1,7))
					else
						usr.powerlevel += 0
					sleep(15)
					usr.kicheck()
			if(usr.training == 0)
				usr.powerlevel += 0

			else
				return













mob
	other
		Tienshinhan
			name = "Tienshinhan"
			icon = 'mobs.dmi'
			icon_state = "tienshinhan"
			race = "Human-jin"
			npc = 1
			powerlevel = 5
			maxpowerlevel = 5
			verb
				Talk()
					set src in oview(1)
					set category = "Communication"
					alert("Greetings, I am Tienshinhan.")
					switch(input("Do you wish to follow the way of 'Tienshinhan'?", "Tienshinhan",text) in list ("Yes","No","Offers"))
						if("Yes")
							usr.master = "Tienshinhan"
						if("Offers")
							alert("You can learn currently: Tayioken")

				Learn()
					set src in oview(1)
					set category = "Communication"
					if(usr.master == "Tienshinhan")
						switch(input("Do you wish to learn the technique, 'Tayioken'?" , "Tienshinhan", text) in list ("Yes","No"))
							if("Yes")
								if(usr.maxpowerlevel < 3000)
									usr << "You need to be a bit stronger."
								if(usr.maxpowerlevel >= 3000)
									usr.contents += new /obj/Tayioken
									alert("Tienshinhan teaches you the way of Tayioken")
					else
						alert("You are not my student!")




		Goku
			name = "Son-Goku"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Saiya-jin"
			icon = 'mobs.dmi'
			npc = 1
			icon_state = "Goku"
			rhair = 40
			ghair = 80
			bhair = 255
			poratta = 0

			verb
				Talk()
					set src in oview(6)
					alert("Hey, [usr]!  What's up?")



		Kame
			name = "Kamé-sennin"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Human"
			icon = 'mobs.dmi'
			npc = 1
			icon_state = "roshi"
			verb
				Learn()
					set src in oview(1)
					set category = "Communication"
					switch(input("Do you wish to learn the technique, 'Kame Hame Ha wave'?" , "Gero", text) in list ("Yes","No"))
						if("Yes")
							if(usr.maxpowerlevel < 1000)
								usr << "You need to be stronger."
							if(usr.maxpowerlevel >= 1000)
								if(usr.will >= 20 && usr.honor >= 20 && usr.purity >= 20)
									usr.contents += new /obj/Kamehameha
									usr.kame = 0
								else
									usr << "<b>You need to be atleast 20 will, honor, and purity,"
		Trunks
			name = "Trunks"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Halfbreed"
			icon = 'trunks.dmi'
			npc = 1
			icon_state = "trunks"
			verb
				Learn()
					set src in oview(1)
					set category = "Communication"
					switch(input("Do you wish to learn the technique, 'Enrage'?" , "Trunks", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 49)
								usr << "You need to be at level 50 or greater before I will teach you this!."
							if(usr.maxpowerlevel >= 50)
								alert("I shall now teach you Enrage.")
								flick("rage", src)
								usr << "<font color = green>{{<font color = white>Trunks<font color = green>}}<font color = white>: You need to focus your ki, and remember the hateful things in the past. For example, the recent death of............"
								usr.contents += new /obj/enrage

		Krillin
			name = "Krillin"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Human"
			icon = 'mobs.dmi'
			npc = 1
			icon_state = "krillin"
			verb
				Learn()
					set src in oview(1)
					set category = "Communication"
					switch(input("Do you wish to learn the technique, 'Destructo Disc'?" , "Goku", text) in list ("Yes","No"))
						if("Yes")
							if(usr.maxpowerlevel < 2000)
								usr << "You need to be stronger."
							if(usr.maxpowerlevel >= 2000)
								usr.contents += new /obj/kienzan
								usr.kame = 0

		Piccolo
			name = "Piccolo"
			powerlevel = 99999999999999999999999999999
			maxpowerlevel = 99999999999999999999999999999
			race = "Namek"
			icon = 'pic.dmi'
			npc = 1
			verb
				Talk()
					set src in oview(1)
					set category = "Communication"
					alert("What do you want,.......")
					switch(input("Do you wish to follow the way of 'Piccolo'?", "Piccolo",text) in list ("Yes","No"))
						if("Yes")
							if(usr.race == "Namek")
								usr.master = "Piccolo"
								alert("Fine, you will be my apprentice.....")
							else
								usr << "Piccolo:  You aren't even a Namek!  Go away!."
				Learn()
					set src in oview(1)
					set category = "Communication"
					if(usr.master == "Piccolo")
						switch(input("Do you wish to learn the technique, 'Special Beam Cannon'?" , "Piccolo", text) in list ("Yes","No"))
							if("Yes")
								if(usr.maxpowerlevel < 15000)
									usr << "Piccolo:  Give me a break, you're so weak you couldn't kill a fly!  Come back when your Max-Powerlevel is above 15,000!"
								if(usr.maxpowerlevel >= 15000)
									usr.contents += new /obj/sbc
					else
						alert("Beat it!  I never agreed to train you!")

		Chouzu
			name = "Chou-zu"
			powerlevel = 10
			maxpowerlevel = 10
			race = "Human"
			icon = 'chouzu.dmi'
			npc = 1
			verb
				Learn()
					set src in oview(1)
					set category = "Communication"
					alert("Hey there!  I'm to weak to do anything, but I can teach you how to make pretty auras!")
					switch(input("Do you wish to learn the technique, 'Make-Pretty-Auras'?" , "Chou-zu", text) in list ("Yes","No"))
						if("Yes")
							if(usr.maxpowerlevel < 2500)
								usr << "You need to be stronger. (like I can talk!)"
							if(usr.maxpowerlevel >= 2500)
								usr.contents += new /obj/Auraz




		Gero
			name = "Gero"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Android"
			icon = 'mobs.dmi'
			npc = 1
			icon_state = "gero"
			verb
				Talk()
					set src in oview(1)
					set category = "Communication"
					alert("Greetings, I am Doctor Gero.")
					switch(input("Do you wish to follow the way of 'Red Ribbon'?", "Gero",text) in list ("Yes","No","Offers"))
						if("Yes")
							if(usr.race == "Android")
								usr.master = "Gero"
							if(usr.race == "Biological Android")
								usr.master = "Gero"
							else
								usr << "You arent an Android."
				Learn()
					set src in oview(1)
					set category = "Communication"
					if(usr.master == "Gero")
						switch(input("Do you wish to learn the technique, 'Tech. Workings'?" , "Gero", text) in list ("Yes","No"))
							if("Yes")
								if(usr.maxpowerlevel < 1000)
									usr << "Weak."
								if(usr.maxpowerlevel >= 1000)
									usr.contents += new /obj/techwork
									usr.contents += new /obj/bukujutsu

						switch(input("Do you wish to learn the technique, 'World Scan'?" , "Gero", text) in list ("Yes","No"))
							if("Yes")
								if(usr.maxpowerlevel < 1000)
									usr << "You need to be a bit stronger."
								if(usr.maxpowerlevel >= 1000)
									usr.contents += new /obj/worldscan

						switch(input("Do you wish to learn the technique, 'Ki Absorb'?" , "Gero", text) in list ("Yes","No"))
							if("Yes")
								if(usr.maxpowerlevel < 5000)
									usr << "You need to be a bit stronger."
								if(usr.maxpowerlevel >= 5000)
									usr.contents += new /obj/kiabsorb
					else
						alert("You are not my student!")

mob
	monsters
		saibaman
			powerlevel = 5000
			maxpowerlevel = 5000
			dead = 0
			icon = 'saiba.dmi'
			npc = 0
			npp = 0
			ko = 0
			safe = 0
			strength = 250
			race = "Saibaman"
			state = "Normal"

mob
	monsters
		janemba
			powerlevel = 10000000
			maxpowerlevel = 10000000
			dead = 0
			icon = 'Janemba.dmi'
			name = "Jenemba"
			npp = 0
			ko = 0
			npc = 0
			safe = 0
			strength = 150
			race = "Demon Lord (Janemba)"
			state = "Normal"

mob
	monsters
		frieza
			powerlevel = 10000000
			maxpowerlevel = 10000000
			dead = 0
			icon = 'ChangeForm4.dmi'
			name = "Frieza"
			npp = 0
			ko = 0
			npc = 0
			safe = 0
			strength = 1000
			race = "Icer (Frieza)"
			state = "Normal"
mob
	monsters
		kingkold
			powerlevel = 15000000
			maxpowerlevel = 15000000
			dead = 0
			icon = 'ChangeForm2.dmi'
			name = "King Kold"
			npp = 0
			ko = 0
			npc = 0
			safe = 0
			strength = 1000
			race = "Icer (King Kold)"
			state = "Normal"

mob
	monsters
		celljr
			powerlevel = 10000000
			maxpowerlevel = 10000000
			dead = 0
			icon = 'celljr.dmi'
			name = "Cell Junior"
			npp = 0
			ko = 0
			npc = 0
			safe = 0
			strength = 1000
			race = "Biological Android (Cell Jr.)"
			state = "Normal"

mob
	monsters
		cell
			powerlevel = 100000000000
			maxpowerlevel = 100000000000
			dead = 0
			icon = 'pcell.dmi'
			name = "Cell"
			npp = 0
			ko = 0
			npc = 0
			safe = 0
			strength = 100000
			race = "Biological Android (Cell)"
			state = "Normal"
mob
	monsters
		hench
			powerlevel = 10000
			maxpowerlevel = 10000
			dead = 0
			icon = 'hench.dmi'
			name = "Frieza's Soldier"
			npp = 0
			ko = 0
			npc = 0
			safe = 0
			strength = 550
			race = "Slug"
			state = "Normal"


mob
	monsters
		Raditz
			powerlevel = 1250
			maxpowerlevel = 1250
			dead = 0
			icon = 'raditzsagamobs.dmi'
			icon_state = "raditz"
			ko = 0
			safe = 0
			npc = 0
			npp = 0
			ssj = 0
			strength = 32
			race = "Saiya-jin (NPC)"
			state = "Normal"
		Vegeta
			powerlevel = 12500
			maxpowerlevel = 12500
			dead = 0
			icon = 'vegeta.dmi'
			icon_state = ""
			npc = 0
			ko = 0
			safe = 0
			npp = 0
			ssj = 0
			strength = 125
			race = "Vegeta (NPC)"
			state = "Normal"
		Buu
			powerlevel = 95000000
			maxpowerlevel = 95000000
			dead = 0
			icon = 'buu.dmi'
			icon_state = ""
			ko = 0
			safe = 0
			npp = 0
			ssj = 0
			alignment = "Evil"
			npc = 0
			strength = 125
			race = "Buu (NPC)"
			state = "Normal"
			name = "Buu"



mob
	other
		drbriefs
			name = "Dr. Briefs"
			npp = 1
			npc = 1
			icon = 'mobs.dmi'
			icon_state = "briefs"
			verb
				Learn()
					set src in oview(1)
					set name = "Learn"
					set category = "Communication"
					if(usr.maxpowerlevel >= 3000)
						if(usr.race == "Earth-sei-jin"||usr.race == "Android"||usr.race == "Biological Android"||usr.race == "Namek-sei-jin")
							switch(input("Do you wish to learn Create?", "Create", text) in list ("Yes","No"))
								if("Yes")
									usr.contents += new /obj/Create
						else
							usr << "I cannot teach you."
					else
						usr << "You must be stronger."





obj/sense/verb
	Sense()
		set category = "Fighting"
		var/huge = 0
		var/strong = 0
		var/weak = 0
		var/ext = 0
		var/mob/M
		usr << "<b>\red Fellow Players:"
		for(M as mob in world)
			if(M.client)
				if(M.powerlevel >= 100)
					ext += 1
				if(M.powerlevel >= 51 && M.powerlevel < 100)
					huge += 1
				if(M.powerlevel >= 26 && M.powerlevel < 50)
					strong += 1
				if(M.powerlevel < 25)
					weak += 1
		spawn(3)
			usr << "<b>\cyan [huge] <font color = yellow>Huge Powers detected! [M]"
			usr << "---------------------------------------"
			usr << "<b>\cyan [strong] <font color = green>Strong Powers detected!"
			usr << "---------------------------------------"
			usr << "<b>\cyan [weak] <font color = white>Weak Powers detected!"
			if(ext >= 1)
				usr << "---------------------------------------"
				usr << "<b>\yellow [ext] <font color = yellow>Extremely Huge Powers can be detected!"

mob
	master
		icon = 'mobs.dmi'
		icon_state = "master"
		name = "Master"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Welcome to,.........HEY, HOW DID YOU GET HERE?!.")
mob
	mastermen
		icon = 'mobs.dmi'
		icon_state = "master"
		name = "Cloaked Man"
		density = 1
		npc = 1
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				usr << "You must always respect Cloud,...."

mob
	mastermentwo
		icon = 'mobs.dmi'
		icon_state = "master"
		name = "Cloaked Man"
		density = 1
		npc = 1
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				usr << "Master Cloud is very powerful,....."

mob
	helperone
		icon = 'mobs.dmi'
		icon_state = "helper one"
		density = 1
		npc = 1
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Welcome!")
				alert("...")
				alert("......")
				alert("It's,....IT'S YOU!  IV'E BEN WAITING SO LOBG TO GIVE YOU THESE!")
				usr << "[src] gives you his underpants?..."
				usr.contents += new /obj/blackgi

mob
	gohan
		icon = 'mobs.dmi'
		icon_state = "gohan"
		density = 1
		npc = 1
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Greetings. How are you today?")

	videl
		icon = 'mobs.dmi'
		icon_state = "videl"
		density = 1
		npc = 1
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Greetings. ..You mouthing at me??")
mob
	helpertwo
		icon = 'mobs.dmi'
		density = 1
		npc = 1
		icon_state = "helper two"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("..........")
				alert("ZzZzZzzzzz........")
				alert("{He's asleep...}")
				if(usr.gave == null)
					usr << "You pick-pocket him for 5000 zenni!"
					usr.zenni += 5000
					usr.gave = 1
				if(usr.gave == 1)
					usr.powerlevel += 0

mob
	helperthree
		icon = 'mobs.dmi'
		name = "Kaio-Shin"
		icon_state = "kaioshin"
		powerlevel = 1000000000000000
		density = 1
		density = 1
		density = 1
		npc = 1
		race = "Mystic (Shin)"
		maxpowerlevel = 1000000000000000

		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Hey!  You are now ready to begin your adventure, but first you need to pick out your alignment...")
				usr.ntalk = 1
				if(usr.chose == 1)
					usr << "You have already chosen, you can't pick again!!"
					usr.loc=locate(34,137,13)
					usr << sound('chocofarm.mid')
				if(usr.chose == 0||usr.chose == null)
					usr.chose = 1
					switch(input("What alignment do you want? (Its important you know the advantages/disadvantages of each alignment.", "Character Creation", text) in list ("Good", "Evil"))
						if("Good")
							usr.alignment = "Good"
						if("Evil")
							usr.alignment = "Evil"
					alert("Dear Traveller, I have two gifts for you!")
					usr.contents += new /obj/unstick
					alert("===Kaio-shin gave you a -RECALL-!===")
					usr.clik = 0
					alert("===Kaio-shin gave you a -GO-!===")
					alert("This -RECALL- will allow you to warp back to the beggining in case you are stuck because you logged out or crashed during a battle.  You cannot use -RECALL- any other time than if you are stuck!  To use it when you're stuck, save then logout, then use recall! Simple!")
					alert("Sometimes after a battle, you will get stuck on the main map in a fighting stance and you cant move, if this ever happens use the -GO- I have given to you and it will correct the issue! Simple!")
					alert("RECALL and GO are found under the 'Fighting' tab!")
					alert("Oh, and people, YOU CLICK THE MONSTERS TO ATTACK!")
					usr.chose = 1
					usr.npp = 0
					usr.loc=locate(34,137,13)
					usr << sound('chocofarm.mid')



mob
	other
		Guy
			name = "Guy"
			icon = 'mobs.dmi'
			icon_state = "guy"
			race = "Human-jin"
			npc = 1
			powerlevel = 1000
			maxpowerlevel = 1000
			verb
				Talk()
					set src in oview(1)
					set category = "Communication"
					alert("I have the legendary pottara fusion earrings,...")
					switch(input("Do you want the earrings?", "Pottara",text) in list ("Yes","No"))
						if("Yes")
							if(usr.maxpowerlevel >= 10000)
								if(usr.guy == 0||usr.guy == null)
									usr << "The guy gives you a rare pair of Pottara earrings!!!"
									usr.contents += new /obj/fusion
									alert("Use them wisely, for with them, you may bring either peace or destruction to all....  They will combine two fighters into one, then multiply that maxpowerlevel by 2.........to use them, have two warriors of the same race wear the earrings and stand side by side, then one of the fighters should lead the fusion with the 'Fuse' command, then,.....and only then,..will both your power be massively great!  Take head of my warning though, you cannot ever unfuse, it is permanent, but sometimes it may be the only way to attain new levels of power,....")
									usr.guy = 1
								else
									alert("I have already given these to you...")
							else
								alert("You are too weak for my gift,...but, in time.......")
						if("No")
							alert("Perhaps you have chosen wisely,...")




mob
	NamekianWarrior
		icon = 'namek.dmi'
		icon_state = "sparfury"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Hah! Hyah! Yah!")

mob
	tellaboutmonsters
		icon = 'mobs.dmi'
		icon_state = "master"
		name = "A Cloaked Man"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Beware, warrior, past this bridge there may be monsters,....")

mob
	Dead1
		icon = 'bodies.dmi'
		icon_state = "android18"
		name = "A corpse"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("....")


mob
	Dead4
		icon = 'bodies.dmi'
		icon_state = "human"
		name = "A corpse"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("....")
mob
	Dead3
		icon = 'bodies.dmi'
		icon_state = "trunks"
		name = "A corpse"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("....")

mob
	Dead2
		icon = 'bodies.dmi'
		icon_state = "android17"
		name = "A corpse"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("....")



mob
	notetwo
		icon = 'note.dmi'
		name = "Town Notice"
		verb
			ReadNote()
				set src in oview(1)
				set category = "Communication"
				alert("Hmm,....it's about SSJ and Tranformations!....")
				usr<<browse(req())

mob
	Alex
		icon = 'super-xcloud.dmi'
		icon_state = ""
		name = "Bob"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("This food is great!")

mob
	note
		icon = 'note.dmi'
		name = "Note"
		verb
			ReadNote()
				set src in oview(1)
				set category = "Communication"
				alert("Hmm,... it's from helperthree,.....")
				alert("Dear Friends,.....I think it's time for me to go on to my dream house in colorado, I hope to see you again in the future,.........Your Friend, helperthree..........")

mob
	Manzak
		icon = 'Manzak.dmi'
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Have you seen my brother anywhere? He's gone into hiding...")

mob
	Fighter1
		icon = 'male-olive.dmi'
		icon_state = "sparfury"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Hya! Hya! Hwah!")
				alert("Man, I'm fighting, leave us alone!")

mob
	Fighter2
		icon = 'male-black.dmi'
		dir = WEST
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("This is SOOO boring,.....")


mob
	Employee
		icon = 'employee.dmi'
		name = "Warrior"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("It's a good thing that this Inn is by this bridge!  They have even stronger saibman across this bridge! Sheesh!")
mob
	sign1
		icon = 'mobs.dmi'
		name = "Sign"
		icon_state = "sign"
		verb
			ReadSign()
				set src in oview(1)
				set category = "Communication"
				alert("<---<---< This way to the stores!")
				alert("Oh, what's this?  Somebody has etched in a marking or two,...")
				alert("I can teach you to use your Auras!!!")

mob
	sign2
		icon = 'mobs.dmi'
		name = "Sign"
		icon_state = "sign"
		verb
			ReadSign()
				set src in oview(1)
				set category = "Communication"
				alert("Keep going up to reach the 'Sparring-Grounds'!!! The best training EVER!  And it's FREE! WHooo-HOoo!!!")



mob
	TrainingMan
		icon = 'male.dmi'
		name= "Fighter3"
		icon_state = ""
		dir = EAST
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("I wish I was strong enough to kill those freaky monsters!")

mob
	Namekperson
		icon = 'namek.dmi'
		name = "Namek Employee"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Sorry, the training center had not been completed yet!")
mob
	BoatRaft
		icon = 'boat.dmi'
		name = "A Raft"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("It's a flimsy looking raft...")
mob
	knight
		icon = 'Knight.dmi'
		name = "A Warrior"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Be careful!  Past this bridge there are very powerful aliens!")
mob
	BoatPerson
		icon = 'med.dmi'
		name = "Namek Person"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("I sure wish that the bridge was still working, this is horrible pricing for those pathetic excuses for rafts!")

mob
	Namekpersonthree
		icon = 'med.dmi'
		name = "Namek Villager"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("We are all that's left, Frieza has ruthlessly destroyed the rest of Namek, he is currently on the Southern continent...")

mob
	RestaurantGuy
		icon = 'namek.dmi'
		name = "Restaurant Owner"
		race = "Namek"
		verb
			Talk()
				set src in oview(3)
				set category = "Communication"
				alert("Welcome to my restaurant!")
				switch(input("How can I help you today?", "Restaurant",text) in list ("Just visiting, thanks","What's on your 'To-Go' menu?"))
					if("Just visiting, thanks")
						usr << "<b>Come back anytime!"
					if("What's on your 'To-Go' menu?")
						alert("Ah!  I'm so glad you asked!  We have field rations available for only 500 zenni!")
						switch(input("Do you want to buy the rations for 500 zenni?", "Restaurant",text) in list ("Yes","No"))
							if("Yes")
								if(usr.zenni <= 499)
									usr << "<b>You need 500 zenni!"
								if(usr.zenni >= 500)
									usr << "<b>You bought a field ration!"
									usr.contents += new /obj/ration
									usr.zenni -= 500





mob
	Namekpersontwo
		icon = 'namek.dmi'
		name = "Namek Fighter"
		icon_state = "sparfury"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("I wish they would hurry up and finish the training center so I would have some place to train!")



mob
	Namekguy
		icon = 'med.dmi'
		name = "Namek Warrior"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert(".........")
				alert(".................")
				alert(".........Please,...leave me alone, can't you see I'm meditating?")

mob
	VillagerPer
		icon = 'mobs.dmi'
		icon_state = "villager"
		name = "Villager"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("A few days after these pod-things flew to earth, some wierd guy shot energy from his hand and blew up the Zalzak bridge!  Now the only way to get across is that old man's boating service...")

mob
	VillagerPerson
		icon = 'mobs.dmi'
		icon_state = "villager"
		name = "Villager"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("!!!")
				alert("YOU MORON GET OUT OF MY HOUSE WHO THE FREAK DO YOU THINK YOU ARE?!")

mob
	BOSS1
		icon = 'mobs.dmi'
		icon_state = "S"
		name = "Saiya-jin Soldier"
		race = "BOSS1"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("!!!")
				if(usr.killedboss == 1)
					del(src)
				else
					alert("How did you get here?!  I thought I killed all of the Villagers!!!  Humph!  Hmm,...let's see, my scouter indacates that you are only level [usr.level]...Ha! Pathetic, I will squash you like a bug!  The Saiya-jins have arrived to conquer this planet and a little [usr.race] like you won't stop us!!!!")
					//alert("---This battle not implamented yet he-he-he--- ~~~Kujila")
					boss1(usr)

mob
	VillagerPersonTwo
		icon = 'mobs.dmi'
		icon_state = "villager2"
		name = "Villager"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Wow!  A visitor!  Nobody usually makes it this far since those wrethed beasts have appeared,...So, welcome Warrior, to our humble village of Zalzak, the last stop before the Zalzak islands!  The bridge was blown up, though, so I doubt you can reach the Islands now...")
mob
	VillagerSIGN
		icon = 'mobs.dmi'
		icon_state = "sign"
		name = "Sign"
		verb
			ReadSign()
				set src in oview(1)
				set name = "Read Sign"
				set category = "Communication"
				alert("The sign reads........'Welcome to Zalzak!  The last stop before the Zalzak Islands!'.....the rest is unreadable...")



mob
	Man
		icon = 'Man.dmi'
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Jeez,...those monsters are tough!  I wish I could party up with somebody!")

mob
	kaioshin
		icon = 'mobs.dmi'
		icon_state = "kaioshin"
		name = "Kaio-shin"
		verb
			Talk()
				set category = "Communication"
				set name = "Talk"
				set src in oview(1)
				alert("Greetings, I am the great Supreme Kai, Kaio-shin!  The training here is far more intense so be careful!  If you need to go back to Earth, talk to the Northern-Kaio!  Now, go train outside!")

			Return_To_Kaios()
				set name = "Return to Kaio's Planet"
				set category = "Training"
				set src in oview(1)
				usr.loc=locate(95,117,2)








obj
	other
		spacepod
			name = "Space-Pod"
			icon = 'raditzsagaturfs.dmi'
			icon_state = "pod"
			npc = 1
			npp = 1
			density = 1
			verb
				Spacepod()
					set name = "Enter Space Pod"
					set category = "Space-Pod"
					set src in oview(1)
					switch(input("Where do you want to go?", "Space Pod", text) in list ( "Earth", "Namek"))
						if("Earth")
							alert("Make it so,...")
							usr.loc=locate(80,73,1)
							usr.icon_state = ""
							usr.density = 1
						if("Namek")
							alert("Make it so,...")
							usr.loc=locate(66,120,5)
							usr.icon_state = ""
							usr.density = 1

