



mob
	var
		lifecycle_delay = 10
		movement_probability = 50


	Move()
		if (isDead())
			return 0
		return ..()

	proc
		Attack(mob/victim)
			var/damage = strength
			victim.TakeDamage(src, damage)

		TakeDamage(mob/attacker, damage)
			if (istype(src, /mob/other))
				usr << "You cannot attack [src]. "
			else
				//damage -= def
				src.powerlevel -= usr.strength

				//var/colour = "white"
				//s_damage(damage,colour,src)
				flick("attack",attacker)
				view(src) << "<font color=yellow><i>[attacker] attacks [src]!</font>"

				if (damage > 0)
					powerlevel -= damage
					//RageCheck()
					if (isDead())
						Die()
						return
				else
					flick("attack",attacker)
					view(src) << "<font color=yellow><i>[src] blocks [attacker]'s attack!.</font>"
					src.powerlevel -= 1


//	proc
//		Attack(mob/M)
//			var/damage = powerlevel
//			M.TakeDamage(src, damage)
//		TakeDamage(mob/attacker, damage)
//			if (istype(src, /mob/other))
//				usr << "<font color=red>No..."
//			else
//				if(src.npc == 1)
//					src.powerlevel += 0
//					usr << "<font color=red>Don't attack npc's....</font>"
//				if(src.npp == 0||src.npp == null)
//					if(src.npc == 0||src.npc == null)
//						src.powerlevel -= usr.strength
//						flick("attack",attacker)
//						src.Die()
//						usr.powerlevel += rand(0,1)
//						usr.random = rand(1,3)
//						if(src.powerlevel >= 1)
//							if(usr.random == 1)
//								view(6) << "<font color = blue><i>[attacker.name] punches [src] in the face."
//
//
//							if(usr.random == 2)
//								view(6) << "<font color = blue><i>[attacker.name] kicks [src]."
//
//							if(usr.random == 3)
//								view(6) << "<font color = blue><i>[attacker.name] stumbles and misses [src]."
//





		isDead()
			if (move == 0)
				return 1
			return 0

		LifeCycle()
			if (client || isDead())
				return 1

			if (prob(movement_probability))
				step_rand(src)

			spawn(lifecycle_delay)
				LifeCycle()



		FlightLearn()
			if(usr.maxpowerlevel >= 100)
				if(usr.flightlearn == 0)
					usr.flightlearn = 1
					usr.contents += new /obj/bukujutsu
					usr << "<font color = red><b><i>You have aquired the knowlage of (flight) <u>Bukujutsu</u></font>!"
				else
					usr.maxpowerlevel += 0
			else
				usr.maxpowerlevel += 0

		KiTechLearn()
			if(usr.maxpowerlevel >= 150)
				if(usr.kitechlearn == 0)
					usr.kitech = "Aquired"
					usr.kitechlearn = 1
					usr << "<font color = red><b><i>You have aquired the knowlage of <u>Ki Tech.</u></font>!"
				else
					usr.maxpowerlevel += 0
			else
				usr.maxpowerlevel += 0

		AuraTechLearn()
			if(usr.maxpowerlevel >= 375)
				if(usr.auratechlearn == 0)
					usr.auratech = "Aquired"
					usr.auratechlearn = 1
					usr << "<font color = red><b><i>You have aquired the knowlage of <u>Aura Tech.</u></font>!"
					usr.contents += new /obj/aura
					usr.contents += new /obj/sense
				else
					usr.maxpowerlevel += 0
			else
				usr.maxpowerlevel += 0

		AuraMake()
			if(usr.maxpowerlevel >= 2500)
				if(usr.aura == 0||usr.aura == null)
					alert("You will now be able to choose your aura color.")
					usr.underlays -= /obj/whiteaura
					usr.aura = 1
					var/cred = input("How much RED do you want in your aura? (0,0,0 = Black Aura, 255,255,255 = White Aura)") as num
					var/cgreen = input("How much GREEN do you want in your aura? (0,0,0 = Black Aura, 255,255,255 = White Aura)") as num
					var/cblue = input("How much BLUE do you want in your aura? (0,0,0 = Black Aura, 255,255,255 = White Aura)") as num
					usr.customred = cred
					usr.customgreen = cgreen
					usr.customblue = cblue




		techcheck()
			if(usr.powerlevel >= usr.maxpowerlevel)
				usr.powerlevel += 0
			if(usr.powerlevel < usr.maxpowerlevel)
				if(usr.tech == 0)
					usr.powerlevel += 0
				if(usr.tech == 1)
					usr.powerlevel += 1
					sleep(5)
					usr.techcheck()


		bitchslap()
			if(src.slap == 0)
				src.powerlevel += 0
			if(src.slap == 1)
				src << "God: BITCH! *God smacks you!*"
				src.maxpowerlevel -= src.maxpowerlevel / 8
				src.will -= 1
				src.honor -= 1
				src.purity -= 1
				src.race = ""





		FocusLearn()
			if(usr.maxpowerlevel >= 425)
				if(usr.focustechlearn == 0)
					usr.focustech = "Aquired"
					usr.focustechlearn = 1
					usr.focused = 0
					usr << "<font color = red><b><i>You have aquired the knowlage of <u>Focus Tech.</u></font>!"
					usr.contents += new /obj/focus
				else
					usr.maxpowerlevel += 0
			else
				usr.maxpowerlevel += 0




		Die()

			if(src.powerlevel <= 0)
				if(src.npp == 1||src.npp == null)
					src << "<b>You feel like your about to die, but the letters <i>N P P</i> appear in your brain."
				if(src.npp == 0)
					src.trainpl = (src.maxpowerlevel * 1.5)
					src.trainpl = round(src.trainpl)
					if(src.race == "Saibaman")
						usr.zenni += 50
						usr << "<b>You get 50 zenni from that kill."
						usr.maxpowerlevel += (rand(1,10))
						src.loc=locate(0,0,0)
						sleep(100)
						del(src)

					if(src.race == "Icer (Frieza)")
						usr.zenni += 30000
						usr << "<b>You get 30000 zenni from that kill."
						usr.maxpowerlevel += (rand(1000,5000))
						src.loc=locate(0,0,0)
						sleep(100)
						del(src)

					if(src.race == "Icer (King Kold)")
						usr.zenni += 30000
						usr << "<b>You get 30000 zenni from that kill."
						usr.maxpowerlevel += (rand(1000,5000))
						src.loc=locate(0,0,0)
						sleep(2000)
						del(src)

					if(src.race == "Biological Android (Cell)")
						usr.zenni += 0
						usr << "<b>You get no zenni from that kill."
						usr.maxpowerlevel += (rand(100000,100001))
						src.loc=locate(0,0,0)
						sleep(2000)
						del(src)

					if(src.race == "Biological Android (Cell Jr.)")
						usr.zenni += 0
						usr << "<b>You get no zenni from that kill."
						usr.maxpowerlevel += (rand(500,1000))
						src.loc=locate(0,0,0)
						sleep(2000)
						del(src)

					if(src.race == "Demon Lord (Janemba)")
						usr.zenni += 0
						usr << "<b>You get no zenni from that kill."
						usr.maxpowerlevel += (rand(1,2000))
						src.loc=locate(0,0,0)
						sleep(2000)
						del(src)

					if(src.race == "Slug")
						usr.zenni += 150
						usr << "<b>You get 150 zenni from that kill."
						usr.maxpowerlevel += (rand(1,10))
						src.loc=locate(0,0,0)
						sleep(100)
						del(src)

					if(src.race == "Saiya-jin (NPC)")
						usr.zenni += 2500
						usr << "<b>You get 2500 zenni from that kill."
						usr.maxpowerlevel += (rand(1,200))
						src.loc=locate(0,0,0)
						sleep(2000)
						new /mob/monsters/Raditz(locate(25,138,1))
						del(src)

					if(src.race == "Scottish Cheese")
						del(src)
					if(src.race == "Buu (NPC)")
						usr.zenni += 5000
						usr << "<b>You get 5000 zenni from that kill."
						usr.maxpowerlevel += (rand(1,1000))
						src.loc=locate(0,0,0)
						src.random = rand(1,5)
					if(src.race == "Vegeta (NPC)")
						usr.zenni += 500000
						usr << "<b>You get 500000 zenni from that kill."
						usr.maxpowerlevel += (rand(1,1000000))
						src.loc=locate(0,0,0)
						src.random = rand(1,5)
						if(src.random == 5)
							switch(input("You are worthy of my attack. Do you wish to learn 'Big Bang Attack'?", "Vegeta", text) in list ("Yes","No"))
								if("Yes")
									usr.contents += new /obj/BigBang
									alert("You learn Big Bang attack!")
									usr.kame = 0
						sleep(2000)
						new /mob/monsters/Vegeta(locate(60,71,9))
					else
						if(src.race == "Android")
							src.loc=locate(0,0,0)
							src << "<b>You get blown to pieces, and you begin to get built by Dr. Gero!"
							sleep(50)
							src.loc=locate(56,111,3)
						else
							if(src.dead == 1)
								src << "You have died again!"
								src.icon_state = ""
								src.spar = 0
								src.dead = 1
								src.safe = 1
								src.ko = 0
								src.loc=locate(54,9,3)
								src.grav = 0
								src.density = 1
								src.powerlevel = src.maxpowerlevel


							if(src.dead == 0)
								if(src.name == usr.name)
									view(6) << "<font color = red><i>[src] dies right infront of you!"
									world << "<font color = red><b>Info: [src] has killed himself."

								else
									view(6) << "<font color = red><i>[src] dies right infront of you!"
									world << "<font color = red><b>Info: [src] has been killed by [usr]."

								src.loc=locate(54,9,3)
								src.powerlevel = src.maxpowerlevel
								src.icon_state = ""
								src.spar = 0
								src.safe = 1
								src.dead = 1
								src.move = 1
								usr.move = 1
								src.overlays += 'halo.dmi'
								src.grav = 0
								src.density = 1
								src.ko = 0
								for(var/mob/characters/M in oview(6))
									if(usr.befriend == M.name)
										if(M.angered == 1)
											usr.powerlevel += 0
										if(M.angered == 0)
											view(10) << "<b><font color = blue>[M.name]: THATS ENOUGH!!!!!!!!!!!!"
											view(10) << "<i><b><font color = red>[M.name] explodes in anger as he sees his best friend die!"
											M.underlays += /obj/whiteaura
											M.powerlevel = (M.powerlevel * 4)
											M.purity += 20
											M.will += 20
											M.ragename = src.name
											M.angered= 1
											M.honor += 20
											M.SSJ()
											M << "<font color = red><font size = 5>Hate <font color = blue>fills your soul as you see your best friend, [src.name], die infront of you."
											sleep(600)
											M.underlays -= /obj/whiteaura
											M.angered = 0
											if(M.powerlevel <= M.maxpowerlevel)
												M.powerlevel += 0
											if(M.powerlevel > M.maxpowerlevel)
												M.powerlevel = M.maxpowerlevel
									else
										if(usr.angered == 1)
											usr.powerlevel += 0
										if(usr.angered == 0)
											view(6) << "<b><font color = blue>[M.name]: aaaAAAHHHHH!!!!!!!!!!"
											view(6) << "<i><b><font color = red>[M.name] explodes in anger as a huge aura surrounds him!"
											M.underlays += /obj/whiteaura
											M.powerlevel = (M.powerlevel * 2)
											M.purity += 1
											M.angered = 1
											M.ragename = src.name
											M.will += 1
											M.honor += 1
											M.SSJ()
											M << "<font color = red>Hate <font color = blue>fills your soul as you see [src.alignment] [src.name] die infront of you."
											sleep(100)
											M.underlays -= /obj/whiteaura
											M.angered = 0
											if(M.powerlevel <= M.maxpowerlevel)
												M.powerlevel += 0
											if(M.powerlevel > M.maxpowerlevel)
												M.powerlevel = M.maxpowerlevel
							else
								usr.powerlevel += 0

			usr.move = 1
			src.move = 1


		KO()
			if(src.powerlevel <= 0)
				view(6) << "<b>[src] is knocked out!!</b>"
				src.ko = 1
				src.move = 0
				src.grav = 0
				sleep(100)
				src.ko = 0
				src.move = 1
				src.powerlevel = 5
				src.random = rand(1,3)
				if(src.random == 3)
					src.maxpowerlevel += rand(1,2)
				if(src.random == 2)
					src.maxpowerlevel += rand(0,1)
				if(src.random == 1)
					src.powerlevel += 0
			else
				src.powerlevel += 0

		FormTwo()
			if(usr.gonessj == null||usr.gonessj == 0)
				if(usr.race == "Icer")
					if(usr.maxpowerlevel >= 100000)
						usr << "<b>You begin to feel your body straining...."
						sleep(rand(1,100))
						usr << "<b>Your body begins to transform!!"
						flick("form2",usr)
						usr << "<b>Your clothes cannot fit your body anymore."
						usr.icon = 'ChangeForm2.dmi'
						usr.gonessj = 1
						usr.state = "Form Two"
						usr.contents += new /obj/transform



		SNJ()
			if(usr.gonessj == 1)
				usr.powerlevel += 0
			if(usr.gonessj == 0||usr.gonessj == null)
				if(usr.race == "Namek")
					if(usr.maxpowerlevel >= 35000)
						if(usr.honor >= 35||usr.purity >= 35||usr.will >= 35)
							usr.random = rand(1,4)
							usr << "You sense a hidden power about to be released from you...."
							if(usr.random == 1||usr.random == 3)
								flick("trans",usr)
								usr.icon = 'super-namek.dmi'
								usr.maxpowerlevel = (usr.maxpowerlevel * 2)
								usr.will += 100
								usr.honor += 100
								usr.purity += 100
								usr.gonessj = 1
								usr << "<b>You sense your power increase greatly."
							if(usr.random == 2||usr.random == 4||usr.random == 5)
								usr << "<b>You couldn't unleash your hidden power."
								usr.gonessj = 1
								sleep(100)
								usr.gonessj = 0
						else
							usr.powerlevel += 0
					else
						usr.powerlevel += 0
				else
					usr.powerlevel += 0
			else
				usr.powerlevel += 0

		semiperfect()
			if(usr.gonesemi == 1)
				usr.powerlevel += 0
			if(usr.gonesemi == 0||usr.gonesemi == null)
				if(usr.race == "Biological Android")
					if(usr.maxpowerlevel >= 100000)
						if(usr.honor >= 1||usr.purity >= 1||usr.will >= 1)
							usr.random = rand(1,4)
							usr << "You feel your body surge with power...."
							if(usr.random == 1||usr.random == 3)
								flick("i2s",usr)
								usr.icon = 'icell.dmi'
								usr.maxpowerlevel = (usr.maxpowerlevel * 2)
								usr.will += 100
								usr.honor += 100
								usr.purity += 100
								usr.contents += new /obj/ssjcell
								usr.ssj = 0
								usr.gonesemi = 1
								usr << "<b>Your body morphs into your next form, SEMIPERFECT-BIO!."
							if(usr.random == 2||usr.random == 4||usr.random == 5)
								usr << "<b>You couldn't unleash your next form..."
								usr.gonesemi = 1
								sleep(100)
								usr.gonesemi = 0
						else
							usr.powerlevel += 0
					else
						usr.powerlevel += 0
				else
					usr.powerlevel += 0
			else
				usr.powerlevel += 0

		perfect()
			if(usr.goneperf == 1)
				usr.powerlevel += 0
			if(usr.goneperf == 0||usr.goneperf == null)
				if(usr.race == "Biological Android")
					if(usr.maxpowerlevel >= 600000)
						if(usr.honor >= 1||usr.purity >= 1||usr.will >= 1)
							usr.random = rand(1,4)
							usr << "You feel your body surge with power...."
							if(usr.random == 1||usr.random == 3)
								flick("s2p",usr)
								usr.icon = 'pcell.dmi'
								usr.maxpowerlevel = (usr.maxpowerlevel * 2)
								usr.will += 100
								usr.honor += 100
								usr.purity += 100
								usr.goneperf = 1
								usr << "<b>Your body morphs into your next form, PERFECT-BIO!."
							if(usr.random == 2||usr.random == 4||usr.random == 5)
								usr << "<b>You couldn't unleash your next form..."
								usr.goneperf = 1
								sleep(100)
								usr.goneperf = 0
						else
							usr.powerlevel += 0
					else
						usr.powerlevel += 0
				else
					usr.powerlevel += 0
			else
				usr.powerlevel += 0


		fat()
			if(usr.gonefat == 1)
				usr.powerlevel += 0
			if(usr.gonefat == 0||usr.gonefat == null)
				if(usr.race == "Majin")
					if(usr.maxpowerlevel >= 35000)
						if(usr.honor >= 1||usr.purity >= 1||usr.will >= 1)
							usr.random = rand(1,4)
							usr << "You sense a power about to be released from you...."
							if(usr.random == 1||usr.random == 3)
								flick("sparstand",usr)
								usr.icon = 'fat.dmi'
								usr.maxpowerlevel = (usr.maxpowerlevel * 2)
								usr.will += 100
								usr.honor += 100
								usr.purity += 100
								usr.gonefat = 1
								usr << "<b>You sense your power increase greatly as you go FAT-MAJIN!"
							if(usr.random == 2||usr.random == 4||usr.random == 5)
								usr << "<b>You couldn't unleash your next form...."
								usr.gonefat = 1
								sleep(100)
								usr.gonefat = 0
						else
							usr.powerlevel += 0
					else
						usr.powerlevel += 0
				else
					usr.powerlevel += 0
			else
				usr.powerlevel += 0

		punk()
			if(usr.gonepunk == 1)
				usr.powerlevel += 0
			if(usr.gonepunk == 0||usr.gonepunk == null)
				if(usr.race == "Majin")
					if(usr.maxpowerlevel >= 150000)
						if(usr.honor >= 1||usr.purity >= 1||usr.will >= 1)
							usr.random = rand(1,4)
							usr << "You sense a power about to be released from you...."
							if(usr.random == 1||usr.random == 3)
								flick("train",usr)
								usr.icon = 'punk.dmi'
								usr.maxpowerlevel = (usr.maxpowerlevel * 2)
								usr.will += 100
								usr.honor += 100
								usr.purity += 100
								usr.gonepunk = 1
								usr << "<b>You sense your power increase greatly as you go PUNK-MAJIN!"
							if(usr.random == 2||usr.random == 4||usr.random == 5)
								usr << "<b>You couldn't unleash your next form...."
								usr.gonepunk = 1
								sleep(100)
								usr.gonepunk = 0
						else
							usr.powerlevel += 0
					else
						usr.powerlevel += 0
				else
					usr.powerlevel += 0
			else
				usr.powerlevel += 0

		kid()
			if(usr.gonekid == 1)
				usr.powerlevel += 0
			if(usr.gonekid == 0||usr.gonekid == null)
				if(usr.race == "Majin")
					if(usr.maxpowerlevel >= 500000)
						if(usr.honor >= 1||usr.purity >= 1||usr.will >= 1)
							usr.random = rand(1,4)
							usr << "You sense a power about to be released from you...."
							if(usr.random == 1||usr.random == 3)
								flick("sparstand",usr)
								usr.icon = 'kidmajin.dmi'
								usr.maxpowerlevel = (usr.maxpowerlevel * 4)
								usr.will += 100
								usr.honor += 100
								usr.purity += 100
								usr.gonekid = 1
								usr << "<b>You sense your power increase greatly as you go KID-MAJIN, the ultimate form!"
							if(usr.random == 2||usr.random == 4||usr.random == 5)
								usr << "<b>You couldn't unleash your next form...."
								usr.gonekid = 1
								sleep(100)
								usr.gonekid = 0
						else
							usr.powerlevel += 0
					else
						usr.powerlevel += 0
				else
					usr.powerlevel += 0
			else
				usr.powerlevel += 0


		DemonPowerUp()
			if(usr.gonessj == 1)
				usr.powerlevel += 0
			if(usr.gonessj == 0||usr.gonessj == null)
				if(usr.race == "Demon")
					if(usr.maxpowerlevel >= 45000)
						if(usr.honor >= 35||usr.purity >= 35||usr.will >= 35)
							usr.random = rand(1,4)
							usr << "You sense a hidden power about to be released from you...."
							if(usr.random == 1||usr.random == 3)
								flick("play",usr)
								usr.maxpowerlevel = (usr.maxpowerlevel * 3)
								usr.will += 100
								usr.honor += 100
								usr.purity += 100
								usr.gonessj = 1
								usr << "<b>You sense your power increase greatly."
							if(usr.random == 2||usr.random == 4||usr.random == 5)
								usr << "<b>You couldn't unleash your hidden power."
								usr.gonessj = 1
								usr.underlays += aura
								sleep(100)
								usr.underlays -= aura
								usr.gonessj = 0
						else
							usr.powerlevel += 0
					else
						usr.powerlevel += 0
				else
					usr.powerlevel += 0
			else
				usr.powerlevel += 0


		SSJ()
			if(usr.kaioken == 1)
				usr << "<b>You begin to get angered, but Kaioken strains your body."
			if(usr.kaioken == 0)
				if(usr.gonessj == 1)
					usr.powerlevel += 0
				if(usr.gonessj == 0)
					if(usr.race == "Saiya-jin"||usr.race == "Halfbreed")
						if(usr.maxpowerlevel >= 100000)
							usr.gonessj = 1
							usr << "<b>Tears start to fill your eyes...."
							oview(6) << "<b>Tears start to fill [usr]'s eyes...."
							usr.icon_state = "ssj"
							sleep(30)
							usr.random = rand(1,2)
							if(usr.random == 1)
								usr << "<b>You calm down, and return to normal."
								usr.icon_state = ""
								usr.gonessj = 0
							if(usr.random == 2)
								usr << "<b>Your hair starts to stand on end..."
								oview(6) << "<b>[usr]'s hair begins to stand on end..."
								sleep(30)
								usr.random = rand(1,2)
								if(usr.random == 1)
									usr << "<b>You calm down, and return to normal."
									usr.icon_state = ""
									usr.gonessj = 0
								if(usr.random == 2)
									usr.random = rand(1,10)
									if(usr.random == 10)
										view(30) << "<b>[usr]: <font size = 6>aaaaaaaAAHHHHHHHHHHHH!!!!!!!!!!!!"
										view(150) << "The ground begins to shake severly!!!</b>"
										sleep(20)
										flick("gonessj",usr)

										usr.maxpowerlevel += 100000
										usr.maxpowerlevel = round(usr.maxpowerlevel)
										usr.icon_state = ""
										usr.overlays = 0
										usr.overlays += 'hair_super_saiyajin.dmi'
										usr.overlays += /obj/tail
										usr.underlays += 'ssjaura.dmi'
										usr.opl = usr.powerlevel
										usr.powerlevel = usr.powerlevel * (rand(2,3))
										sleep(50)
										usr.overlays += 'elec.dmi'
										sleep(50)
										usr.powerlevel = usr.opl
										usr.random = rand(1,2)
										if(usr.random == 1)
											usr << "<b>You do not yet know the extent of Super Saiya-jin 2."
											usr.maxpowerlevel -= 100000
											usr << "<b>You get control of your body again."
											usr.underlays -= 'ssjaura.dmi'
											usr.underlays -= 'elec.dmi'
											usr.overlays -= 'hair_super_saiyajin.dmi'

											//var/hairover
											//hairover:icon = 'hair_black_spikey.dmi'
											//hairover:icon += rgb(rhair,ghair,bhair)
											//usr.overlays += hairover
											if(usr.hair == "short")
												var/hairover = 'hair_black_short.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover


											if(usr.hair == "spikey")
												var/hairover = 'hair_black_spikey.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover


											if(usr.hair == "long")
												var/hairover = 'hair_black_long.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover

											if(usr.hair == "vegeta")
												var/hairover = 'hair_vegeta.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover
											if(usr.hair == "goku")
												var/hairover = 'hair_goku.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover
										if(usr.random == 2)
											usr.gonessj = 1
											usr << "<b>You understand the extent of Super Saiya-jin 2!!</b>"
											usr << "<b>You get control of your body again."
											usr.underlays -= 'ssjaura.dmi'
											usr.overlays -= 'hair_super_saiyajin.dmi'
											usr.contents += new /obj/ssj
											usr.ssj = 0
											if(usr.hair == "short")
												var/hairover = 'hair_black_short.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover


											if(usr.hair == "spikey")
												var/hairover = 'hair_black_spikey.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover


											if(usr.hair == "long")
												var/hairover = 'hair_black_long.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover

											if(usr.hair == "vegeta")
												var/hairover = 'hair_vegeta.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover
											if(usr.hair == "goku")
												var/hairover = 'hair_goku.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover
											usr.gonessj = 0
											//var/hairover
											//hairover:icon = 'hair_black_spikey.dmi'
											//hairover += rgb(rhair,ghair,bhair)
											//usr.overlays += hairover

									else

										view(30) << "<b>[usr]: <font size = 5>aaaAAAHHHHHHHHHHHH!!!!!!!!!!!!"
										view(150) << "The ground begins to shake!!!</b>"
										sleep(20)
										flick("gonessj",usr)
										usr.icon_state = ""
										usr.overlays = 0
										usr.overlays += 'hair_super_saiyajin.dmi'
										usr.underlays += 'ssjaura.dmi'
										usr.opl = usr.powerlevel
										usr.powerlevel = usr.powerlevel * (rand(2,3))
										sleep(50)
										usr.powerlevel = usr.opl
										usr.random = rand(1,2)
										if(usr.random == 1)
											usr << "<b>You do not yet know the extent of Super Saiya-jin."

											usr << "<b>You get control of your body again."
											usr.underlays -= 'ssjaura.dmi'
											//usr.overlays += 'hair_black_spikey.dmi'
											usr.overlays -= 'hair_super_saiyajin.dmi'

											if(usr.hair == "short")
												var/hairover = 'hair_black_short.dmi'
												usr.overlays += hairover


											if(usr.hair == "spikey")
												var/hairover = 'hair_black_spikey.dmi'
												usr.overlays += hairover


											if(usr.hair == "long")
												var/hairover = 'hair_black_long.dmi'
												usr.overlays += hairover

											if(usr.hair == "vegeta")
												var/hairover = 'hair_vegeta.dmi'
												usr.overlays += hairover
											if(usr.hair == "goku")
												var/hairover = 'hair_goku.dmi'
												usr.overlays += hairover
											usr.gonessj = 0
											//var/hairover
											//hairover:icon = 'hair_black_spikey.dmi'
											//hairover += rgb(rhair,ghair,bhair)
											//usr.overlays += hairover
										if(usr.random == 2)
											usr.gonessj = 1
											usr << "<b>You understand the extent of Super Saiya-jin!!</b>"
											usr << "<b>You get control of your body again."
											usr.underlays -= 'ssjaura.dmi'
											//usr.overlays += 'hair_black_spikey.dmi'
											if(usr.hair == "short")
												var/hairover = 'hair_black_short.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover


											if(usr.hair == "spikey")
												var/hairover = 'hair_black_spikey.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover


											if(usr.hair == "long")
												var/hairover = 'hair_black_long.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover

											if(usr.hair == "vegeta")
												var/hairover = 'hair_vegeta.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover
											if(usr.hair == "goku")
												var/hairover = 'hair_goku.dmi'
												hairover += rgb(rhair,ghair,bhair)
												usr.overlays += hairover
											usr.contents += new /obj/ssj
											usr.ssj = 0
											usr.overlays -= 'hair_super_saiyajin.dmi'
											//var/hairover
											//hairover:icon = 'hair_black_spikey.dmi'
											//hairover += rgb(rhair,ghair,bhair)
											//usr.overlays += hairover








//mob/monsters
//	New()
//		..()
//		spawn(rand(10))
//			LifeCycle()
//		return
//
//	LifeCycle()
//		if (client || isDead())
//			return
//
//		var/action_taken
//
//		for (var/mob/other_mob in oview(1, src))
//			if (istype(other_mob, /mob/monsters) || other_mob.isDead())
//				continue
//
//			Attack(other_mob)
//			action_taken = 1
//
//
//		for (var/mob/other_mob in oview(3, src))
//			if (istype(other_mob, /mob/monsters) || other_mob.isDead())
//				continue
//
//			step_towards(src, other_mob)
//			action_taken = 1
//
//		if (action_taken)
//			spawn(lifecycle_delay)
//				LifeCycle()
//			return
//		..()
//
//mob/clone
//	New()
//		..()
//		spawn(rand(10))
//			LifeCycle()
//		return
//
//	LifeCycle()
//		if (client || isDead())
//			return
//
//		var/action_taken
//
//		for (var/mob/other_mob in oview(1, src))
//			if (istype(other_mob, /mob/characters) || other_mob.isDead())
//				continue
//
//			Attack(other_mob)
//			action_taken = 1
//

//		for (var/mob/other_mob in oview(3, src))
//			if (istype(other_mob, /mob/characters) || other_mob.isDead())
//				continue
//
//			step_towards(src, other_mob)
//			action_taken = 1
//
//		if (action_taken)
//			spawn(lifecycle_delay)
//				LifeCycle()
//			return
//		..()
//
//
//
mob/monsters
	New()
		..()
		spawn(rand(10))
			LifeCycle()
		return

	LifeCycle()
		if (client || isDead())
			return

		var/action_taken

		for (var/mob/monster in oview(1, src))
			if (istype(monster, /mob/monsters) || monster.isDead())
				continue

			Attack(monster)
			action_taken = 1


		for (var/mob/monster in oview(3, src))
			if (istype(monster, /mob/monsters) || monster.isDead())
				continue

			step_towards(src, monster)
			action_taken = 1

		if (action_taken)
			spawn(lifecycle_delay)
				LifeCycle()
			return
		..()

mob/clone
	New()
		..()
		spawn(rand(10))
			LifeCycle()
		return

	LifeCycle()
		if (client || isDead())
			return

		var/action_taken

		for (var/mob/monster in oview(1, src))
			if (istype(monster, /mob/characters) || monster.isDead())
				continue

			Attack(monster)
			action_taken = 1


		for (var/mob/monster in oview(3, src))
			if (istype(monster, /mob/characters) || monster.isDead())
				continue

			step_towards(src, monster)
			action_taken = 1

		if (action_taken)
			spawn(lifecycle_delay)
				LifeCycle()
			return
		..()
