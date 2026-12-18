



obj
	spiritbomb
		verb
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
			sbomb(mob/characters/M in oview(15))
				set name = "Spirit Bomb"
				set category = "Fighting"
				if(usr.kame == 1)
					usr << "You are firing something already."
				if(usr.kame == 0)
					if(M.npc == 1)
						usr << "They are an NPC."
					if(M.npp == 0)
						var/dam = input("How much do you wish to put into the spirit bomb?") as num|null
						if(dam > usr.maxpowerlevel)
							view(6) << "[usr] explodes from putting too much energy in the Spirit Bomb."
							usr.powerlevel = 0
							usr.Die()
						if(dam <= usr.maxpowerlevel)
							view(6) << "[usr] begins charging a Spirit Bomb!!!</u></b>"
							var/snart = new /obj/sbomb(locate(usr.x,usr.y+1,usr.z))
							usr.icon_state = "sbomb"
							usr.kame = 1
							sleep(100)
							usr.kame = 0
							s_missile(/obj/sbomb,usr,M)
							del(snart)
							sleep(5)
							M.powerlevel -= dam
							usr.powerlevel -= dam
							usr.KO()
							M.Die()



obj
	it
		verb
			Instant_Transmission()//mob/characters/M in world)
				set name = "Instant Transmission"
				set category = "Fighting"
				if(usr.dead == 1)
					usr << "<b>You cannot while you are dead."
				if(usr.inabattle == 1)
					usr << "<b>You cannot while you are fighting."

				if(usr.dead == null||usr.dead == 0)
					if(usr.inabattle == 0||usr.inabattle == null)
						var/list/ItOps1 = list("Manerk", "Zalzak", "Narret", "Cancel")
						var/ItOp1 = input(usr, "Where do you wish to Instant Transmission to?", "Instant Transmission", "Manerk") in ItOps1
						switch (ItOp1)

							if ("Manerk")
								usr.loc=locate(42,119,12)
								usr << "<b>You warped to Manerk!</b>"
							if ("Zalzak")
								if(usr.zalzak == 1)
									usr.loc=locate(58,81,12)
									usr << "<b>You warped to Zalzak!</b>"
								else
									usr << "You begin to focus but then relize that you've never been to Zalzak and therefore is clueless to where it is located!"
							if ("Narret")
								if(usr.narret == 1)
									usr.loc=locate(64,57,12)
									usr << "<b>You warped to Narret!</b>"
								else
									usr << "You begin to focus but then relize that you've never been to Narret and therefore is clueless to where it is located!"

							if ("Cancel")
								usr << "<i><b>You thought about Instant Transmissioning, but you decided not to</b></i>"



obj
	worldscan
		verb
			World_Scan()
				set category = "Fighting"
				set name = "World Scan"
				for(var/mob/characters/M in world)
					if(M.z == usr.z)
						usr << "<b>------------------"
						usr << "<b><font color = blue>[M] :<font color = green> [M.powerlevel]"
						usr << "<b><font color = blue>[M]: Location: ([M.x],[M.y])"
					else
						usr.powerlevel += 0


obj
	uniscan
		verb
			Uni_Scan()
				set category = "Fighting"
				set name = "Universal Scan"
				for(var/mob/characters/M in world)
					usr << "<b>------------------"
					usr << "<b><font color = blue>[M] :<font color = green> [M.powerlevel]"
					usr << "<b><font color = blue>[M]: Location: ([M.x],[M.y])"









obj
	regen
		verb
			Regeneration()
				set name = "Regeneration"
				set category = "Fighting"
				if(usr.tech == 1)
					usr << "You feel yourself stop healing."
					usr.tech = 0
				else
					usr << "You feel yourself begin healing."
					usr.tech = 1
					usr.techcheck()

obj
	techwork
		verb
			Tech_Workings()
				set name = "Technical Workings"
				set category = "Fighting"
				if(usr.tech == 1)
					usr << "You turn off your Technical Workings."
					usr.tech = 0
				else
					usr << "You turn on your Technical Workings."
					usr.tech = 1
					usr.techcheck()

obj
	wrap
		verb
			Wrap(mob/characters/M in oview(6))
				set name = "KI-Wrap"
				set category = "Fighting"
				if(usr.ased == 1)
					usr << "<b>You have wrapped recently!!  Wait!!</b>"
				if(usr.ased == 0)
					if(usr.spar == 1)
						usr << "<b>You cant while sparring."
					if(usr.spar == 0)
						if(usr.flight == 1)
							usr << "<b>You are too busy to! (You are flying)."
						if(usr.flight == 0)
							M.kiloc = M.loc
							s_missile('assimilate.dmi',usr,M)
							view(6) << "[usr.name] launches an KI-Wrap attack at [M.name]!"
							sleep(5)
							if(M.loc == M.kiloc)
								usr.ased = 1
								view(6) << "<font color = blue><i>[M] gets held by [usr]'s KI-Wrap!!"
								sleep(5)
								M.move = 0
								M.overlays += /obj/assim
								sleep(100)
								usr.ased = 0
								M.overlays -= /obj/assim
								M.move = 1




							else
								view(6) << "<font color = blue><i>[M] had stepped out of the way, causing the KI-Wrap to go by him!"


obj
	fatwrap
		verb
			Wraptwo(mob/characters/M in oview(6))
				set name = "Fat-Wrap"
				set category = "Fighting"
				if(usr.ased == 1)
					usr << "<b>You have wrapped recently!!  Wait!!</b>"
				if(usr.ased == 0)
					if(usr.spar == 1)
						usr << "<b>You cant while sparring."
					if(usr.spar == 0)
						if(usr.flight == 1)
							usr << "<b>You are too busy to! (You are flying)."
						if(usr.flight == 0)
							M.kiloc = M.loc
							s_missile('assimilate.dmi',usr,M)
							view(6) << "[usr.name] launches an Fat-Wrap attack at [M.name]!"
							sleep(5)
							if(M.loc == M.kiloc)
								usr.ased = 1
								view(6) << "<font color = blue><i>[M] gets held by [usr]'s Fat-Wrap!!"
								sleep(5)
								M.move = 0
								M.overlays += /obj/assim
								sleep(100)
								usr.ased = 0
								M.overlays -= /obj/assim
								M.move = 1




							else
								view(6) << "<font color = blue><i>[M] had stepped out of the way, causing the Fat-Wrap to go by him!"




obj
	kiabsorb
		verb
			Ki_Absorb()
				set name = "Ki Absorb"
				set category = "Fighting"
				if(usr.spar == 1)
					usr << "<b>You cant while sparring."
				if(usr.spar == 0)
					if(usr.flight == 1)
						usr << "<b>You are too busy to! (You are flying)."
					if(usr.flight == 0)
						if(usr.absorb == 1)
							usr << "<b>You are currently waiting to absorb."
						if(usr.absorb == 0)
							view(6) << "<b><font color = blue>[usr.name] gets ready to absorb."
							usr.absorb = 1
							sleep(50)
							usr.absorb = 0




obj
	bukujutsu
		verb
			bukujutsu()
				set name = "Bukujutsu"
				set category = "Fighting"
				if(usr.spar == 1)
					usr << "Not while sparring."
				if(usr.spar == 0)
					if(usr.z == 3)
						usr << "<b>There isnt enough room here."
					if(usr.z == 10)
						usr << "<b>Its way too heavy in here..."
					else
						if(usr.flight == 1)
							usr << "You float to the ground..."
							usr.density = 1
							usr.flight = 0
							usr.meditate = 0
							usr.icon_state = ""
						else
							usr << "You begin to float above...."
							usr.density = 0
							usr.flight = 1
							usr.meditate = 0
							usr.icon_state = "buku"



obj
	aura
		verb
			powerup()
				set name = "Power Up"
				set category = "Fighting"
				if(usr.ptime == 1)
					usr << "You just cant seem too."
				if(usr.ptime == 0)
					if(usr.powered == null||1||0)
						if(usr.powerlevel >= usr.maxpowerlevel)
							usr << "You're at full powerlevel."
						if(usr.powerlevel < usr.maxpowerlevel)
							usr << "<B>An aura flickers around you."
							var/aura = 'whiteaura.dmi'
							aura += rgb(usr.customred,usr.customgreen,usr.customblue)
							usr.underlays += aura
							if(usr.powerlevel >= 1000000)
								usr.overlays += /obj/ray
							if(usr.powerlevel < 1000000)
								usr.powerlevel += 0
							usr.powerlevel += (usr.maxpowerlevel / rand(8,10))
							usr.powerlevel = round(usr.powerlevel)
							usr.stamina -= rand(1,10)
							sleep(50)
							if(usr.stamina <= 10)

								usr.underlays -= aura
							if(usr.stamina > 11)
								if(usr.powerlevel >= usr.maxpowerlevel)
									usr.underlays -=aura

								if(usr.powerlevel < usr.maxpowerlevel)
									usr.powerlevel += (usr.maxpowerlevel / rand(8,10))
									usr.powerlevel = round(usr.powerlevel)
									usr.stamina -= rand(1,10)
									sleep(50)
								if(usr.stamina <= 10)

									usr.underlays -= aura
								if(usr.stamina > 11)
									if(usr.powerlevel >= usr.maxpowerlevel)
										usr.underlays -= aura

									if(usr.powerlevel < usr.maxpowerlevel)
										usr.powerlevel += (usr.maxpowerlevel / rand(8,10))
										usr.powerlevel = round(usr.powerlevel)
										usr.stamina -= rand(1,10)
										sleep(50)
									if(usr.stamina <= 10)

										usr.underlays -= aura
									if(usr.stamina > 11)
										if(usr.powerlevel >= usr.maxpowerlevel)
											usr.underlays -= aura

										if(usr.powerlevel < usr.maxpowerlevel)
											usr.powerlevel += (usr.maxpowerlevel / rand(8,10))
											usr.powerlevel = round(usr.powerlevel)
											usr.stamina -= rand(1,10)
											sleep(50)
										if(usr.stamina <= 10)

											usr.underlays -= aura
										if(usr.stamina > 11)
											if(usr.powerlevel >= usr.maxpowerlevel)
												usr.underlays -= aura

											if(usr.powerlevel < usr.maxpowerlevel)
												usr.powerlevel += (usr.maxpowerlevel / rand(8,10))
												usr.powerlevel = round(usr.powerlevel)
												usr.stamina -= rand(1,10)
												sleep(50)
											if(usr.stamina <= 10)

												usr.underlays -= aura
											if(usr.stamina > 11)
												if(usr.powerlevel >= usr.maxpowerlevel)
													usr.underlays -= aura

												if(usr.powerlevel < usr.maxpowerlevel)
													usr.powerlevel += (usr.maxpowerlevel / rand(8,10))
													usr.powerlevel = round(usr.powerlevel)
													usr.stamina -= rand(1,10)
													sleep(50)
												if(usr.stamina <= 10)

													usr.underlays -= aura
												if(usr.stamina > 11)
													if(usr.powerlevel >= usr.maxpowerlevel)
														usr.underlays -= aura

													if(usr.powerlevel < usr.maxpowerlevel)
														usr.powerlevel += (usr.maxpowerlevel / rand(8,10))
														usr.powerlevel = round(usr.powerlevel)
														usr.stamina -= rand(1,10)
														sleep(50)
													if(usr.stamina <= 10)

														usr.underlays -= aura
													if(usr.stamina > 11)
														if(usr.powerlevel >= usr.maxpowerlevel)
															usr.underlays -= aura

														if(usr.powerlevel < usr.maxpowerlevel)
															usr.powerlevel += (usr.maxpowerlevel / rand(8,10))
															usr.powerlevel = round(usr.powerlevel)
															usr.stamina -= rand(1,10)
															sleep(50)
														if(usr.stamina <= 10)

															usr.underlays -= aura
														if(usr.stamina > 11)
															if(usr.powerlevel >= usr.maxpowerlevel)
																usr.underlays -= aura

															if(usr.powerlevel < usr.maxpowerlevel)
																usr.powerlevel += (usr.maxpowerlevel / rand(8,10))
																usr.powerlevel = round(usr.powerlevel)
																usr.stamina -= rand(1,10)

							usr << "You finish powering up."
							usr.underlays -= aura
							usr.overlays -= /obj/ray
							usr.ptime = 1
							sleep(1800)
							usr.ptime = 0




			powerdown()
				set name = "Power Down"
				set category = "Fighting"
				var/amount = input("What powerlevel do you wish to powerdown to?", "Power Down") as num|null
				if(amount >= usr.powerlevel)
					usr << "<b>You must power-up for that."
				if(amount < usr.powerlevel)
					if(amount < 0)
						usr << "<b>You dont want to die, do you?"
					if(amount >= 1)
						usr << "<b>You lower your powerlevel to <font color = blue>[amount]</font>."
						oview(20) << "<i><font color = blue>You sense a powerlevel drop in the distance."
						usr.powerlevel = amount
						usr.overlays -= 'whiteaura.dmi'
						usr.overlays -= /obj/whiteaura
						usr.overlays -= 'whiteaura.dmi'
						usr.overlays -= /obj/whiteaura
						usr.overlays -= 'whiteaura.dmi'
						usr.overlays -= /obj/whiteaura
						usr.overlays -= 'whiteaura.dmi'
						usr.overlays -= /obj/whiteaura

obj
	focus
		verb
			Focus()
				set name = "Focus"
				set category = "Fighting"
				set desc = "To focus inner strength."
				if(usr.ptime == 1)
					usr << "You cant seem to store it."
				if(usr.ptime == 0)
					if(usr.focused == 1)
						usr << "You are focused already."
					if(usr.focused == 0)
						var/amount = input("How much powerlevel do you wish to focus?", "Focus") as num|null
						if(amount > (usr.maxpowerlevel * 2))
							usr << "<b>You begin to feel the energy absorb into  you...."
							sleep(20)
							view(6) << "<font color = blue><i>[usr] explodes while focusing energy into himself!"
							usr.powerlevel = 0
							usr.Die()
						if(amount <= (usr.maxpowerlevel * 2))
							usr << "<b>You begin to feel the energy absorb into you...."
							usr.focused = 1
							sleep(20)
							usr.powerlevel = amount
							sleep(300)
							if(usr.powerlevel <= usr.maxpowerlevel)
								usr.powerlevel += 0
								usr.ptime = 1
								usr.focused = 0
								sleep(3000)
								usr.ptime = 0
							if(usr.powerlevel > usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel
								usr << "<b>The energy escapes from you."
								usr.ptime = 1
								usr.focused = 0
								sleep(3000)
								usr.ptime = 0







obj
	Kaioken
		verb
			Kaioken()
				set category = "Fighting"
				var/amount = input("What level of Kaioken?") as num|null
				if(amount == 0||amount == null)
					usr << "<b>You begin to release your kaioken...."
					sleep(rand(50,150))
					usr.kaioken = 0
					if(usr.powerlevel < usr.maxpowerlevel)
						usr.powerlevel += 0
					if(usr.powerlevel >= usr.maxpowerlevel)
						usr.powerlevel = usr.maxpowerlevel
					usr.underlays -= 'kaioaura.dmi'
				if(amount >= 1)
					if(amount > (usr.maxpowerlevel / 1341))
						usr << "<b>From too much pressure, you explode under Kaioken!!!"
						view(6) << "<b>[usr] explodes from the use of Kaioken!"
						usr.powerlevel = 0
						usr.Die()
					if(amount <= (usr.maxpowerlevel / 1341))
						if(usr.kaioken == 1)
							usr << "You need to wait."
						if(usr.kaioken == 0)
							if(amount >= 1000)
								view(8) << "<b><font color = red><font size = 4>SUPER KAIOKEN!!!!!!!!</b>"
								usr.powerlevel += (amount * 1341)
								usr.powerlevel = round(usr.powerlevel)
								usr.kaiokenstrain()
							else
								amount = round(amount)
								usr.powerlevel += (amount * 1341)
								usr.powerlevel = round(usr.powerlevel)
								view(6) << "<font color = red><b>KAIOKEN TIMES [amount]!!!"
								usr.stamina -= (rand(1,30))
								usr.kaiokenstrain()
							usr.underlays += 'kaioaura.dmi'
							usr.kaioken = 1

					else
						usr << "FAULT"

//Blasts//
obj
	kame
		icon = 'turfs.dmi'
		icon_state = "Kame"
		layer = MOB_LAYER + 99

obj
	Kamehameha
		verb
			Kamehameha(mob/characters/M in oview(6))
				set name = "Kame Hame Ha"
				set category = "Fighting"
				if(M.npc == 1)
					usr << "You cannot attack them. They are an NPC."
				if(M.npp == 0)
					if(usr.kame == 1)
						usr << "<tt>You are currently using Kame Hame Ha."
					if(usr.kame == 0)
						if(usr.move == 0)
							usr << "<tt>You cant now."
						if(usr.move == 1)
							var/amount = input("How much energy do you wish to put into it?") as num|null
							amount = round(amount)
							if(amount <= 0)
								view(6) << "[usr] dies from putting too much energy in his Kame Hame Ha wave."
								usr.powerlevel = 0
								usr.Die()
							if(amount >= 1)
								if(amount > usr.powerlevel)
									usr.kame = 1
									view(6) << "<font color = red>[usr]:<font color = white> <tt>Kaaaa....."
									sleep(30)
									view(6) << "<font color = red>[usr]:<font color = white> <tt>Meeee....."
									sleep(30)
									usr.overlays += /obj/kame
									view(6) << "<font color = red>[usr]:<font color = white> <tt>Haaaa....."
									sleep(30)
									view(6) << "<font color = red>[usr]:<font color = white> <tt>Meeee....."
									sleep(30)
									view(6) << "<font color = red>[usr]:<font color = white> <tt>HAAAA!!!!!"
									view(6) << "<font color = red>From putting too much energy in the Kame Hame Ha wave, [usr] explodes!"
									usr.overlays -= /obj/kame
									usr.powerlevel = 0
									usr.kame = 0
									usr.overlays -= /obj/kame
									usr.Die()
								if(amount <= usr.powerlevel)
									usr.kame = 1
									view(6) << "<font color = red>[usr]:<font color = white> <tt>Kaaaa....."
									sleep(30)
									view(6) << "<font color = red>[usr]:<font color = white> <tt>Meeee....."
									sleep(30)
									usr.overlays += /obj/kame
									view(6) << "<font color = red>[usr]:<font color = white> <tt>Haaaa....."
									sleep(30)
									view(6) << "<font color = red>[usr]:<font color = white> <tt>Meeee....."
									sleep(30)
									view(6) << "<font color = red>[usr]:<font color = white> <tt>HAAAA!!!!!"
									usr.overlays -= /obj/kame
									if(M.z == usr.z)
										usr.overlays -= /obj/kame
										s_missile('kame.dmi', usr, M)
										usr.kame = 0
										usr.powerlevel -= amount
										if(M.absorb == 1)
											view(6) << "[M] absorbs [usr]'s Kame Hame ha!"
											M.powerlevel += amount
										if(M.absorb == 0)
											M.powerlevel -= amount
											view(6) << "<font color = red>[usr] shoots a Kame Hame Ha at [M]!!!"
										M.Die()
										usr.KO()
									else
										usr << "<b>You launch your Kame Hame Ha, but [M] is out of sight."
										usr.overlays -= /obj/kame
										usr.kame = 0

obj
	BigBang
		verb
			BigBang(mob/characters/M in oview(6))
				set name = "Big Bang"
				set category = "Fighting"
				if(usr.kame == 1)
					usr << "<tt>You are currently using a blast"
				if(usr.kame == 0)
					if(usr.move == 0)
						usr << "<tt>You cant now."
					if(usr.move == 1)
						var/amount = input("How much energy do you wish to put into it?") as num|null
						amount = round(amount)
						if(amount <= 0)
							view(6) << "[usr] dies from putting too much energy in his Big Bang Attack."
							usr.powerlevel = 0
							usr.Die()
						if(amount >= 1)
							if(amount > usr.powerlevel)
								usr.kame = 1
								usr.overlays += /obj/kame
								view(6) << "<font color = red>[usr]:<font color = white> <tt>Big"
								sleep(30)
								view(6) << "<font color = red>[usr]:<font color = white> <tt>Bang"
								sleep(30)
								sleep(30)
								view(6) << "<font color = red>[usr]:<font color = white> <tt>ATTACK!!!"
								view(6) << "<font color = red>From putting too much energy in the Big Bang Attack, [usr] explodes!"
								usr.overlays -= /obj/kame
								usr.powerlevel = 0
								usr.kame = 0
								usr.Die()
							if(amount <= usr.powerlevel)
								usr.kame = 1
								usr.overlays += /obj/kame
								view(6) << "<font color = red>[usr]:<font color = white> <tt>Big"
								sleep(20)
								view(6) << "<font color = red>[usr]:<font color = white> <tt>Bang"
								sleep(20)
								view(6) << "<font color = red>[usr]:<font color = white> <tt>ATTACK!!!"
								usr.overlays -= /obj/kame
								if(M.z == usr.z)
									usr.overlays -= /obj/kame
									s_missile('kame.dmi', usr, M)
									usr.kame = 0
									usr.powerlevel -= amount
									if(M.absorb == 1)
										view(6) << "[M] absorbs [usr]'s Big Bang attack!"
										M.powerlevel += amount
									if(M.absorb == 0)
										if(M.powerlevel >= usr.powerlevel)
											M.random = rand(1,3)
											if(M.random == 3)
												view(6) << "[M] reflects [usr]'s blast back at him!"
												s_missile('bigbang.dmi', M, usr)
												usr.powerlevel -= amount
												usr.Die()
											else

												view(6) << "<font color = red>[usr] shoots a Big Bang Attack at [M]!!!"
												M.powerlevel -= amount
										else
											view(6) << "<font color = red>[usr] shoots a Big Bang Attack at [M]!!!"
											M.powerlevel -= amount


											M.Die()
											usr.KO()
								else
									usr << "<b>You launch your Big Bang Attack, but [M] is out of sight."
								usr.overlays -= /obj/kame
								usr.kame = 0

