obj
	BoomBox
		verb
			Play_Song(S as sound)
				set category = "Police"
				set name = "Play Song"
				world<<sound(S)



obj
	transform
		verb
			Transform()
				set category = "Fighting"
				set name = "Transform/Revert"
				switch(input("Which form do you wish to Transform/Revert?","Transform",text) in list("Form Two","Form Three","Form Four", "Form Five","Revert","None"))
					if("Form Two")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 20000)
								view(6) << "<font color = green>-[usr.name]<font color = white> begins to transform!-"
								flick("form2",usr)
								usr.icon = 'ChangeForm2.dmi'
								usr.powerlevel = usr.maxpowerlevel * 3
								usr.state = "Form Two"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You must be in Form One."

					if("Form Three")
						if(usr.state == "Form Two")
							if(usr.maxpowerlevel >= 50000)
								view(6) << "<font color = green>-[usr.name]<font color = white> begins to transform!-"
								flick("form3",usr)
								usr.icon = 'ChangeForm3.dmi'
								usr.powerlevel = usr.maxpowerlevel * 4
								usr.state = "Form Three"
							else
								usr << "<i>You still are too weak...."

						else
							usr << "<b>You must be in Form Two."

					if("Form Four")
						if(usr.state == "Form Three")
							if(usr.maxpowerlevel >= 200000)
								view(6) << "<font color = green>-[usr.name]<font color = white> begins to transform!-"
								flick("form4",usr)
								usr.icon = 'ChangeForm4.dmi'
								usr.powerlevel = usr.maxpowerlevel * 5
								usr.state = "Form Four"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You must be in Form Three."
					if("Form Five")
						if(usr.state == "Form Four")
							if(usr.maxpowerlevel >= 400000)
								view(6) << "<font color = green>-[usr.name]<font color = white> begins to transform!-"
								flick("form5",usr)
								usr.icon = 'ChangeForm5.dmi'
								usr.powerlevel = usr.maxpowerlevel * 5
								usr.state = "Form Five"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You must be in Form Four."
					if("Revert")
						if(usr.state == "Normal")
							usr << "You are reverted already."
						else
							view(6) << "<font color = green>-[usr.name]<font color = white> begins to revert from [usr.state]-"
							flick("revert",usr)
							usr.icon = 'changling.dmi'
							usr.state = "Normal"
							if(usr.powerlevel >= usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel

obj
	enrage
		verb
			Enrage()
				set category = "Fighting"
				if(usr.entime == 1)
					usr << "You are still too angry..."
				if(usr.entime == null||usr.entime == 0)
					usr << "<font face = Arial><font size = 2><font color = silver>You begin to get enraged....remembering all the hateful things in your past......"
					usr.powerlevel += 1
					usr.entime = 1
					usr.icon_state = "ssj"
					usr.powerlevel += (rand(1,(usr.maxpowerlevel)))
					usr.FormTwo()
					usr.SNJ()
					usr.SSJ()
					usr.fat()
					usr.punk()
					usr.kid()
					usr.semiperfect()
					usr.perfect()
					usr.DemonPowerUp()
					sleep(40)
					usr.icon_state = ""
					sleep(rand(1,1200))
					usr.entime = 0
					usr << "You begin to calm..."
					usr.powerlevel = usr.maxpowerlevel





obj
	Tayioken
		verb
			Tayioken()
				set category = "Fighting"
				if(usr.tayio == 1)
					usr << "You need to wait..."
				if(usr.tayio == null||usr.tayio == 0)
					view(6) << "<b><font color = red>TAYIOKEN!!!"
					usr.tayio = 1
					for(var/mob/characters/M in oview(6))
						M << "<font color = green>You are blinded by [usr]'s Tayioken!"
						M:sight = 1
					sleep(rand(1,100))
					for(var/mob/M in world)
						M:sight = 0
					usr.tayio = 0

obj
	Auraz
		verb
			AuraON()
				if(usr.ssj == 0||usr.ssj == null)
					set category = "Fighting"
					var/aura = 'whiteaura.dmi'
					aura += rgb(usr.customred,usr.customgreen,usr.customblue)
					usr.underlays += aura
				if(usr.ssj == 1)
					set category = "Fighting"
					var/ssjaura = 'ssjaura.dmi'
					aura += rgb(usr.customred,usr.customgreen,usr.customblue)
					usr.underlays += ssjaura

			AuraOFF()
				set category = "Fighting"
				var/aura = 'whiteaura.dmi'
				var/ssjaura = 'ssjaura.dmi'
				var/Uelec = 'Uelec.dmi'
				var/elec = 'elec.dmi'
				var/ray = 'ray.dmi'
				aura += rgb(usr.customred,usr.customgreen,usr.customblue)
				usr.underlays -= aura
				usr.underlays -= ssjaura
				usr.underlays -= ray
				usr.underlays -= elec
				usr.underlays -= Uelec







obj
	user
		icon = 'male.dmi'
obj
	telepath
		verb
			Telepath(mob/characters/M in oview(150), msg as text)
				set category = "Communication"
				usr << "<b>----><font color = blue>{{<font color = white>Telepathy<font color = blue>}}<font color = red>:<font color = white> [msg]"
				M << "<b><----<font color = blue>{{<font color = white>Telepathy<font color = blue>}}<font color = red>[usr]:<font color = white> [msg]"


obj
	fusion
		name = "Poratta Earrings"
		icon = 'poratta.dmi'
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'poratta.dmi'
					usr << "You remove the [src.name]."
					usr.poratta = 0
				else
					src.worn = 1
					usr.overlays += 'poratta.dmi'
					usr << "You wear the [src.name]."
					usr.poratta = 1
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
			Fuse(mob/characters/M in oview(1))
				set category = "Fighting"
				if(M.race == usr.race||usr.race == "All")
					if(M.poratta == 1)
						if(M.name == usr.name)
							usr.powerlevel += 0
						else
							var/lead = copytext(usr.name,1,5)
							var/load = copytext(M.name,6)
							usr.random = rand(1,2)
							if(usr.random == 1)
								var/hairover = 'hairstrip.dmi'
								hairover += rgb(M.rhair,M.ghair,M.bhair)
								usr.overlays += hairover
							if(usr.random == 2)
								var/hairovertwo = 'hairstrip2.dmi'
								hairovertwo += rgb(M.rhair,M.ghair,M.bhair)
								usr.overlays += hairovertwo

							view(6) << "[M] and [usr] fuse to make [lead][load]!!!"
							view(6) << "<font face = arial><tt>---===FUSION HA!!!===---"
							M.icon = 0
							M.density = 0
							M.overlays = 0
							M.move = 0
							M.plarper = 1
							M.name = "[lead][load]"
							usr.name = "[lead][load]"
							usr.overlays += M.overlays
							usr.contents += M.contents
							M.overlays = 0
							M.loc=locate(usr.x,usr.y,usr.z)
							M.follow = usr.name
							usr.maxpowerlevel += M.maxpowerlevel
							usr.maxpowerlevel = usr.maxpowerlevel * 2
							M.fusionfollow()
							//usr.maxpowerlevel += M.maxpowerlevel


mob
	proc
		fusionfollow()
			for(var/mob/characters/M in world)
				if(src.follow == usr.name)
					src.loc = usr.loc
					sleep(1)
					src.fusionfollow()
				else
					..()


mob
	flerp
		race = "Earth-sei-jin"
		name = "Freaky"
		maxpowerlevel = 75000
		icon = 'mobs.dmi'
		icon_state = "vegetto"

obj
	unstick
		verb
			Unsticktwo()
				set category = "Fighting"
				set name = "Recall"
				if(usr.dead == 1)
					usr << "<b>You cannot use -RECALL- unless you logged out in a battle-arena!</b>"
				if(usr.inabattle == 1)
					usr << "<b>You cannot use -RECALL- unless you logged out in a battle-arena!</b>"
				if(usr.recalloff == 1)
					usr << "<b>You cannot use -RECALL- unless you logged out in a battle-arena!</b>"
				if(usr.dead == 0)
					if(usr.inabattle == 0)
						if(usr.recalloff == 0)
							usr.loc=locate(34,137,13)
							usr << sound('chocofarm.mid')
							usr << "<b>You are instantly warped back to the starting area....</b>"
			Unstickthree()
				set category = "Fighting"
				set name = "Go"
				usr.icon_state = ""
				src.icon_state = ""
				usr.move = 1
				src.move = 1


obj
	ssj
		verb
			Revert()
				set category = "Fighting"
				set name = "Revert"
				if(usr.ssj == 0)
					usr << "<b>You arent in SSJ."

				if(usr.ssj == 1)
					usr << "<b>You begin to calm down...."
					usr.underlays -= 'mysticaura.dmi'
					usr.underlays -= 'mysticaura.dmi'
					usr.underlays -= 'mysticaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.icon = usr.oicon
					usr.icon_state = ""
					usr.overlays -= 'ssj4-hair.dmi'
					usr.overlays -= 'elec.dmi'
					usr.overlays -= 'Uelec.dmi'
					usr.overlays -= 'hair_black_spikey_mystic.dmi'
					usr.overlays -= 'hair_super_saiyajin.dmi'
					usr.overlays -= 'ssj3.dmi'
					usr.faceicon = usr.ofaceicon
					usr.state = "Normal"


					//var/hairover = 'hair_black_spikey.dmi'
					//hairover += rgb(rhair,ghair,bhair)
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
					if(usr.powerlevel <= usr.maxpowerlevel)
						usr.powerlevel += 0
					if(usr.powerlevel > usr.maxpowerlevel)
						usr.powerlevel = usr.maxpowerlevel
					usr.ssj = 0
			Transform()
				set category = "Fighting"
				set name = "Transform"
				if(usr.stamina <= 5)
					usr << "You feel too weak to."
				if(usr.stamina >= 6)
					if(usr.ssj == 1)
						usr << "You are in SSJ already."
					if(usr.ssj == 0)
						if(usr.maxpowerlevel < 100000)
							usr << "<b>You seem too weak to."
						if(usr.maxpowerlevel >= 100000 && usr.maxpowerlevel < 199999)
							usr << "<b>You explode in rage as you go Super Saiya-jin."
							oview(6) << "<b>**<font color = red>[usr]'s hair begins to stand on end as a golden aura surrounds him.<font color = white>**"
							usr.overlays += 'hair_super_saiyajin.dmi'
							usr.overlays -= 'hair_vegeta.dmi'
							usr.overlays -= 'hair_goku.dmi'
							usr.overlays -= 'hair_black_short.dmi'
							usr.overlays -= 'hair_black_long.dmi'
							usr.overlays -= 'hair_black_spikey.dmi'
							usr.underlays += 'ssjaura.dmi'
							usr.ssj = 1
							usr.ofaceicon = usr.faceicon
							usr.faceicon = 'ssjgoku.bmp'
							usr.state = "Super Saiya-jin"
							usr.powerlevel = (usr.powerlevel * (rand(2,2.2)))
							usr.powerlevel = round(usr.powerlevel)
							usr.tiredssj()
						if(usr.maxpowerlevel >= 200000 && usr.maxpowerlevel < 499999)
							if(usr.ssj == 1)
								usr.powerlevel += 0
							if(usr.ssj == 0)
								usr << "<b>You explode in rage as you go Ultimate Super Saiya-jin."
								oview(6) << "<b>**<font color = red>[usr]'s hair begins to stand on end and spike up as a blast of electricity jets across him and a golden aura surrounds him.<font color = white>**"
								usr.overlays += 'hair_super_saiyajin.dmi'
								usr.overlays += 'Uelec.dmi'
								usr.overlays -= 'hair_vegeta.dmi'
								usr.overlays -= 'hair_goku.dmi'
								usr.overlays -= 'hair_black_short.dmi'
								usr.overlays -= 'hair_black_long.dmi'
								usr.overlays -= 'hair_black_spikey.dmi'
								usr.underlays += 'ssjaura.dmi'
								usr.ofaceicon = usr.faceicon
								usr.faceicon = 'ssj2gohan.bmp'
								usr.ssj = 1
								usr.state = "Ultimate Super Saiya-jin"
								usr.powerlevel = (usr.powerlevel * (rand(2,2.5)))
								usr.powerlevel = round(usr.powerlevel)
								usr.tiredssj()


						if(usr.maxpowerlevel >= 500000 && usr.maxpowerlevel < 9999999)
							if(usr.ssj == 1)
								usr.powerlevel += 0
							if(usr.ssj == 0)
								usr << "<b>You explode in rage as you go Super Saiya-jin 2."
								oview(6) << "<b>**<font color = red>[usr]'s hair begins to stand on end and spike up as electricity flows around him and a golden aura surrounds him.<font color = white>**"
								usr.overlays += 'hair_super_saiyajin.dmi'

								usr.overlays -= 'hair_vegeta.dmi'
								usr.overlays -= 'hair_goku.dmi'
								usr.overlays -= 'hair_black_short.dmi'
								usr.overlays -= 'hair_black_long.dmi'
								usr.overlays -= 'hair_black_spikey.dmi'

								usr.overlays += 'elec.dmi'
								usr.underlays += 'ssjaura.dmi'
								usr.ofaceicon = usr.faceicon
								usr.faceicon = 'ssj2gohan.bmp'
								usr.ssj = 1
								usr.state = "Super Saiya-jin 2"
								usr.powerlevel = (usr.powerlevel * (rand(3,3.5)))
								usr.powerlevel = round(usr.powerlevel)
								usr.tiredssj()
						if(usr.maxpowerlevel >= 1000000)
							if(usr.ssj == 1)
								usr.powerlevel += 0
							if(usr.ssj == 0)
								if(usr.race == "Saiya-jin")
									if(usr.moon == 1)
										usr << "<b>You explode in rage as you begin to go Super Saiya-jin 4."
										oview(6) << "<b>**<font color = red>[usr]'s hair begins to spike backwards, as he grows red hair on his chest.<font color = white>**"
										usr.overlays += 'ssj4-hair.dmi'
										usr.oicon = usr.icon
										usr.icon = 'ssj4.dmi'

										usr.overlays -= 'hair_black_spikey.dmi'
										usr.overlays += 'elec.dmi'
										usr.overlays -= 'hair_black_spikey.dmi'
										usr.overlays -= 'hair_super_saiyajin.dmi'
										usr.overlays -= 'hair_vegeta.dmi'
										usr.overlays -= 'hair_goku.dmi'
										usr.overlays -= 'hair_black_short.dmi'
										usr.overlays -= 'hair_black_long.dmi'
										usr.overlays -= 'hair_black_spikey.dmi'
										usr.underlays += 'ssjaura.dmi'
										usr.state = "Super Saiya-jin 4"
										usr.ssj = 1
										usr.powerlevel = (usr.powerlevel * (rand(6,6.5)))
										usr.powerlevel = round(usr.powerlevel)
										usr.tiredssj()
									if(usr.moon == 0||usr.moon == null)
										usr << "<b>You explode in rage as you begin to go Super Saiya-jin 3."
										oview(6) << "<b>**<font color = red>[usr]'s hair begins to spike backwards, as his eyebrows begin to dispatch.<font color = white>**"
										usr.overlays += 'ssj3.dmi'
										usr.overlays += 'elec.dmi'
										usr.overlays -= 'hair_black_spikey.dmi'
										usr.overlays -= 'hair_black_spikey.dmi'
										usr.overlays -= 'hair_black_spikey.dmi'
										usr.overlays -= 'hair_super_saiyajin.dmi'
										usr.overlays -= 'hair_vegeta.dmi'
										usr.overlays -= 'hair_goku.dmi'
										usr.overlays -= 'hair_black_short.dmi'
										usr.overlays -= 'hair_black_long.dmi'
										usr.overlays -= 'hair_black_spikey.dmi'

										usr.underlays += 'ssjaura.dmi'
										usr.state = "Super Saiya-jin 3"
										usr.ofaceicon = usr.faceicon
										usr.faceicon = 'ssj2gohan.bmp'
										usr.ssj = 1
										usr.powerlevel = (usr.powerlevel * (rand(4,4.5)))
										usr.powerlevel = round(usr.powerlevel)
										usr.tiredssj()


								if(usr.race == "Halfbreed")
									usr << "<b>You explode in rage as you begin to go Mystic Super-Saiya-Jin!"
									oview(6) << "<b>**<font color = red>[usr] has a powerful glow around him! <font color = white>**"
									usr.oicon = usr.icon
									usr.overlays += 'elec.dmi'
									var/hairover = 'hair_black_spikey_mystic.dmi'
									hairover += rgb(rhair,ghair,bhair)
									usr.underlays += 'mysticaura.dmi'
									usr.overlays -= 'hair_super_saiyajin.dmi'
									usr.overlays -= 'hair_vegeta.dmi'
									usr.overlays -= 'hair_goku.dmi'
									usr.overlays -= 'hair_black_short.dmi'
									usr.overlays -= 'hair_black_long.dmi'
									usr.overlays -= 'hair_black_spikey.dmi'
									usr.overlays += 'hair_black_spikey_mystic.dmi'
									usr.state = "Mystic"
									usr.ssj = 1
									usr.powerlevel = (usr.powerlevel * (rand(6,6.5)))
									usr.powerlevel = round(usr.powerlevel)
									usr.tiredssj()

obj
	ssjcell
		verb
			Revert()
				set category = "Fighting"
				set name = "Revert"
				if(usr.ssj == 0)
					usr << "<b>You arent in SSJ."

				if(usr.ssj == 1)
					usr << "<b>You begin to calm down...."
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.overlays -= 'elec.dmi'
					usr.overlays -= 'Uelec.dmi'
					usr.faceicon = usr.ofaceicon
					usr.state = "Normal"
					usr.ssj = 0
					if(usr.powerlevel <= usr.maxpowerlevel)
						usr.powerlevel += 0
					if(usr.powerlevel > usr.maxpowerlevel)
						usr.powerlevel = usr.maxpowerlevel
			SSJ()
				set category = "Fighting"
				set name = "Transform"
				if(usr.stamina <= 5)
					usr << "You feel too weak to."
				if(usr.stamina >= 6)
					if(usr.ssj == 1)
						usr << "You are in SSJ already."
					if(usr.ssj == 0)
						if(usr.maxpowerlevel < 100000)
							usr << "<b>You seem too weak to."
						if(usr.maxpowerlevel >= 100000 && usr.maxpowerlevel < 490000)
							usr << "<b>You feel your Saiya-jin cells explode in rage as you go Super Saiya-jin."
							oview(6) << "<b>**<font color = red>[usr] --- a golden aura surrounds him.<font color = white>**"
							usr.underlays += 'ssjaura.dmi'
							usr.ssj = 1
							usr.state = "Super Saiya-jin"
							usr.powerlevel += 100000
							usr.powerlevel = round(usr.powerlevel)
							usr.tiredssjcell()
						if(usr.maxpowerlevel >= 600000)
							if(usr.ssj == 1)
								usr.powerlevel += 0
							if(usr.ssj == 0)
								usr << "<b>You feel your Saiya-jin cells explode in rage as you go Super Saiya-jin 2."
								oview(6) << "<b>**<font color = red>[usr] --- electricity flows around him and a golden aura surrounds him.<font color = white>**"
								usr.overlays += 'elec.dmi'
								usr.underlays += 'ssjaura.dmi'
								usr.ssj = 1
								usr.state = "Super Saiya-jin 2"
								usr.powerlevel += 300000
								usr.powerlevel = round(usr.powerlevel)
								usr.tiredssjcell()




mob
	proc
		tiredssj()
			if(usr.ssj == 1)
				sleep(rand(100,200))
				usr.stamina -= (rand(1,5))
				if(usr.stamina <= 0)
					usr.ssj = 0
					usr << "<b>You feel the strain of the Super Saiya-jin."
					usr.stamina = 0
					usr.powerlevel = 0
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.overlays -= 'elec.dmi'
					usr.overlays -= 'Uelec.dmi'
					usr.overlays -= 'hair_super_saiyajin.dmi'
					usr.overlays -= 'ssj3.dmi'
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
					usr.icon_state = ""
					usr.state = "Normal"
					usr.KO()
				if(usr.stamina >= 1)
					usr.tiredssj()

mob
	proc
		tiredssjcell()
			if(usr.ssj == 1)
				sleep(rand(100,200))
				usr.stamina -= (rand(1,5))
				if(usr.stamina <= 0)
					usr.ssj = 0
					usr << "<b>You feel the strain of the Super Saiya-jin."
					usr.stamina = 1
					usr.powerlevel = 0
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.overlays -= 'elec.dmi'
					usr.state = "Normal"
					usr.KO()
				if(usr.stamina >= 1)
					usr.tiredssjcell()


mob
	proc
		kaiokenstrain()
			if(usr.kaioken == 1)
				sleep(rand(100,200))
				usr.stamina -= (rand(1,5))
				if(usr.stamina <= 0)
					usr << "<b>You feel the strain of Kaioken."
					usr.stamina = 0
					usr.powerlevel = 0
					usr.underlays -= 'kaioaura.dmi'
					usr.kaioken = 0
					usr.KO()
				if(usr.stamina >= 1)
					usr.kaiokenstrain()



obj
	tail
		icon = 'tail.dmi'
		layer = MOB_LAYER + 5


obj
	flute
		icon = 'turfs.dmi'
		icon_state = "flute"
		name = "Tapion's Flute"
		verb
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				usr.tapion = 0
				Move(usr)
			Play()
				set category = "Inventory"
				if(usr.tapion == 1)
					usr << "<b>But you feel soothed already..."
				if(usr.tapion == 0)
					usr.icon_state = "play"
					usr.tapion = 1
					usr.underlays += /obj/whiteaura
					usr << 'tapion.mid'
					usr.move = 1
					for(var/mob/M in view(6))
						M << "<b><font color = silver><font size = 1>You feel a chill go down your spine as the calming melody of Tapion is played by [usr]."
						M << 'tapion.mid'
						M.powerlevel *= 1.1
						M.powerlevel = round(M.powerlevel)
						sleep(100)
						M << "<b>The melody drives into your heart. It fills your body with good."
						sleep(1020)
						M << "<b>As the melody stops, you feel your body reguivinate."
						M.powerlevel = M.maxpowerlevel
						M.stamina = 100
						M.icon_state = ""
						M.tapion = 0







obj
	tay
		icon = 'tayioken.bmp'
		layer = MOB_LAYER + 99999999999999999999999999999999

obj
	senzu
		icon = 'turfs.dmi'
		icon_state = "senzu"
		name = "Senzu Bean"
		verb
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
			Eat()
				set category = "Inventory"
				usr.powerlevel = usr.maxpowerlevel
				usr.stamina = 150
				usr << "<b>You feel better as you eat a Senzu Bean."
				del(src)

	ration
		icon = 'turfs.dmi'
		icon_state = "senzu"
		name = "Rations"
		desc = "Restores 1000 HP"
		verb
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
			Eat()
				set category = "Inventory"
				if(usr.MAXHP > 1000)
					usr.HP += 1000
				if(usr.MAXHP < 1000)
					usr.HP = usr.MAXHP
				usr << "<b>You feel better as you eat the rations."
				del(src)
	potion
		icon = 'turfs.dmi'
		icon_state = "senzu"
		name = "Potion"
		desc = "Restores 500 HP"
		verb
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
			Eat()
				set category = "Inventory"
				if(usr.MAXHP > 500)
					usr.HP += 500
				if(usr.MAXHP < 500)
					usr.HP = usr.MAXHP
				usr << "<b>You feel better as you drink the potion."
				del(src)
	hipotion
		icon = 'turfs.dmi'
		icon_state = "senzu"
		name = "Hi-Potion"
		desc = "Restores 2000 HP"
		verb
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
			Eat()
				set category = "Inventory"
				if(usr.MAXHP > 2000)
					usr.HP += 2000
				if(usr.MAXHP < 2000)
					usr.HP = usr.MAXHP
				usr << "<b>You feel better as you drink the Hi-Potion."
				del(src)

obj
	ray
		icon = 'ray.dmi'
		layer = MOB_LAYER + 99999999999999999999



obj
	maniack
		butteredtoast
			name = "Buttered Toast"
			desc = "Buttered Toast"
			icon = 'maniack.dmi'
			icon_state = "butteredtoast"
			verb
				Eat()
					usr <<"MmmmmMmmmMmmmm.. buttered toast.."
					usr.powerlevel -= 5
					usr.contents -= /obj/maniack/butteredtoast
		GRAVY
			name = "Gravy"
			desc = "Gravy"
			icon = 'maniack.dmi'
			icon_state = "GRAVY"
			verb
				Drink()
					usr <<"MmmmmMmmmMmmmm.. Gravy...."
					usr.powerlevel -= 5
					usr.contents -= /obj/maniack/GRAVY
		BreakDanceSheet
			name = "Sheet"
			desc = "Sheet"
			icon = 'maniack.dmi'
			icon_state = "sheet"
			verb
				Break_Dance_On_Meh()
					set category = "Maniack"
					set src in oview(0)
					if(usr.name == "Maniack")
						flick("breakdance", usr)
						src<<"[usr] busts a move!!"
					else
						usr<<"Yeh cant break dance like Maniack can!!!"
						world <<"[usr] tries to break dance like Maniack but [usr] is too WHITE"

		verb
			ButteredToastMake()
				new /obj/maniack/butteredtoast(loc=usr.x+1,usr.y,usr.z)

			GravyMake()
				new /obj/maniack/GRAVY(loc=usr.x+1,usr.y,usr.z)

obj
	wover
		icon = 'turfs.dmi'
		icon_state = "wover"
		density = 0
		layer = MOB_LAYER + 99999



obj
	ki
		icon = 'skills.dmi'
		icon_state = "ki"
		layer = MOB_LAYER + 99


obj
	WeightTraining100
		icon = 'weight-objs.dmi'
		icon_state = "w100"
		lift = 0
		layer = MOB_LAYER + 99
		verb
			Lift()
				set category = "Training"
				set src in oview(0)
				usr << "This isn't even a challenge,....but it's fun!"



obj
	MeditationPad
		icon = 'turfs.dmi'
		icon_state = "whitefloor"
		verb
			Meditate()
				set category = "Training"
				set src in oview(1)
				if(usr.meditate == 1)
					usr << "You are currently meditating."
				else
					if(usr.flight == 1)
						usr << "Not while flying."
					if(usr.flight == 0)
						usr.meditate = 1
						usr.icon_state = "meditate"
						usr.move = 0
						sleep(50)
						usr.random = rand(1,4)
						if(usr.random == 1)
							usr << "You have not gained any knowlage from that."
							usr.move = 1
							usr.icon_state = ""
							usr.meditate = 0
						if(usr.random == 4)
							usr << "You have not gained any knowlage from that."
							usr.move = 1
							usr.icon_state = ""
							usr.meditate = 0
						if(usr.random == 2)
							usr << "You feel a bit wiser."
							usr.move = 1
							usr.icon_state = ""
							usr.maxpowerlevel += rand(1,3)
							usr.meditate = 0
						if(usr.random == 3)
							usr << "You have gained superior knowlage."
							usr.move = 1
							usr.icon_state = ""
							usr.maxpowerlevel += rand(2,5)
							usr.meditate = 0
						usr.stamina += 5
						usr.FlightLearn()
						usr.AuraTechLearn()
						usr.KiTechLearn()
						usr.FocusLearn()
						if(usr.stamina >= usr.maxstamina)
							usr.stamina = 100
						usr.random = rand(1,30)
						if(usr.random == 30)
							usr << "<b><font size = 4>You feel more purified."
							usr.purity += 1
							usr.random = rand(1,29)
						if(usr.random == 29)
							usr << "<b><font size = 4>You feel more honor enter your blood."
							usr.honor += 1
							usr.random = rand(1,28)
						if(usr.random == 28)
							usr << "<b><font size = 4>You get more will to fight."
							usr.will += 1
						else
							usr.powerlevel += 0

obj
	MoneyThing
		icon = 'turfs.dmi'
		icon_state = "mach"
		density = 1
		verb
			HitPunchingBagLikeAMuthaFeckaYeahPeepah()
				set name = "Money Machine"
				set desc = "Hit it to get free money!"
				set category = "Training"
				set src in oview(1)
				if(usr.flight == 1)
					usr << "Not while flying."
				if(usr.flight == 0)
					usr << "100 zenni pops out,...You get +100 zenni!"
					usr.zenni += 100




obj
	SpeedBag
		icon = 'weight-objs.dmi'
		icon_state = "speed"
		density = 1
		verb
			HitPunchingBagLikeAMuthaFeckaYeahPeepah()
				set name = "Speed Bag"
				set category = "Training"
				set src in oview(1)
				if(usr.flight == 1)
					usr << "Not while flying."
				if(usr.flight == 0)
					if(usr.dir == 4)

						flick("speedhit",src)
						flick("weight-training-right", usr)
						usr << "This is not even a challenge,..."
						//usr.random = rand(1,12)
						//if(usr.random == 12)
							//usr.move = 1
							//usr.icon_state = ""
							//usr.maxpowerlevel += 1
							//usr.meditate = 0
							//usr.FlightLearn()
							//usr.KiTechLearn()
							//usr.AuraTechLearn()
							//usr.FocusLearn()
						//else
							//usr.maxpowerlevel += 0
					else
						usr << "You must face the speed bag."



obj
	Machine
		icon = 'turfs.dmi'
		icon_state = "mach"
		density = 1
		verb
			HitPunchingBagLikeAMuthaFeckaYeahPeepah()
				set name = "Punching Contest"
				set category = "Training"
				set src in oview(1)
				set desc = "Win Zenni!"
				if(usr.flight == 1)
					usr << "Not while flying."
				if(usr.flight == 0)
					if(usr.dir == 8)
						if(usr.move == 0)
							usr << "Not now."
						if(usr.move == 1)
							view(6) << "<b>[usr] pulls his arm back..."
							usr.move = 0
							sleep(rand(1,60))
							flick("machhit",src)
							flick("weight-training-right", usr)
							if(usr.move == 0)
								usr.move = 1
								usr.icon_state = ""
								usr.maxpowerlevel += rand(1,4)
								var/damage = (usr.powerlevel / (rand(1,8)))
								damage = round(damage)
								damage += (rand(0,15))
								view(6) << "<font color = blue><i>[usr] hits the machine, doing about [damage] damage to it."
								usr.random = rand(1,2)
								if(usr.random == 2)
									if(damage >= 1000000)
										var/oloc
										flick("machdes",src)
										view(6) << "<font color = blue><i>[usr] hits the machine too hard, destroying it!!"
										oloc = src.loc
										src.loc=locate(10,150,150)
										var/err = new /obj/machwreck
										usr.zenni += (rand(1,1000))
										sleep(rand(1,600))
										usr << "You got some Zenni from that last hit."

										del(err)
										src.loc=oloc
									if(damage < 1000000)
										usr.zenni += (rand(1,1000))
										usr << "You got some Zenni from that last hit."

								if(usr.random == 1)
									usr.maxpowerlevel += rand(1,2)


								usr.meditate = 0
								usr.FlightLearn()
								usr.KiTechLearn()
								usr.AuraTechLearn()
								usr.FocusLearn()
							else
								view(6) << "<font color = blue><i>[usr] his the machine, doing [usr.powerlevel / (rand(2,8))] damage to the machine!"
								usr.maxpowerlevel += 0
								usr.move = 1
								usr.icon_state = ""
								usr.meditate = 0

obj
	machwreck
		icon = 'turfs.dmi'
		icon_state = "machdead"
obj
	DragonballStatue
		icon = 'weight-objs.dmi'
		icon_state = "magicball"
		density = 1

obj
	whiteaura
		icon = 'auras.dmi'
		icon_state = "whiteaura"

obj
	kaioaura
		icon = 'auras.dmi'
		icon_state = "kaioaura"

obj
	spar
		verb
			Punch(mob/characters/M in oview(1))
				set src in oview(1)
				set category = "Training"
				if(usr.flight == 1)
					usr << "Not while flying!"
				if(usr.flight == 0)
					if(usr.spar == 0)
						usr << "You need to be sparring!"
					if(usr.spar == 1)
						if(usr.ko == 1)
							usr << "You are knocked out at the moment..."
						if(usr.ko == 0)
							if(usr.blocking == 1)
								usr << "Not while blocking!"
							if(usr.blocking == 0)
								if(M.spar == 0)
									usr << "He's not ready to spar."
								if(M.spar == 1)
									if(M.ko == 1)
										usr << "You can't hit a man when he's down..."
									if(M.ko == 0)
										if(M.blocking == 1)
											usr.random = rand(1,3)
											if(usr.random == 3)
												view(6) << "<font color = blue><i>[usr] breaks [M]'s block and punches him!"
												M.powerlevel -= (usr.maxpowerlevel / rand(8,25))
												M.powerlevel = round(M.powerlevel)
												M.blocking = 0
												flick("sparhit", M)
												flick("sparpunch", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(15,75)

											else
												view(6) << "<font color = blue><i>[M] blocks [usr]'s attack!"
										if(M.blocking == 0)
											usr.random = rand(1,5)
											if(usr.random == 5)
												usr << "<font color = blue><i>[usr] stumbles and misses!"
											if(usr.random == 4)
												usr << "<font color = blue><i>[usr] smashes [M] right in the face!"
												M.powerlevel -= (usr.powerlevel / rand(15,25))
												M.powerlevel = round(M.powerlevel)
												flick("sparhit", M)
												flick("sparpunch", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(20,75)
											if(usr.random == 3)
												usr << "<font color = blue><i>[M] counters [usr]'s attack and punches him in the face!"
												usr.powerlevel -= (M.maxpowerlevel / rand(15,25))
												usr.powerlevel = round(usr.powerlevel)
												flick("sparhit", usr)
												flick("sparpunch", M)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.KO()
											if(usr.random == 2)
												usr << "<font color = blue><i>[usr] punches [M] in the shoulder!"
												usr.powerlevel -= (M.maxpowerlevel / rand(15,25))
												usr.powerlevel = round(usr.powerlevel)
												flick("sparhit", usr)
												flick("sparpunch", M)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.KO()
											else
												usr << "<font color = blue><i>[usr] punches [M] in the stomach."
												M.powerlevel -= (usr.powerlevel / rand(15,20))
												M.powerlevel = round(M.powerlevel)

												flick("sparhit", M)
												flick("sparpunch", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(20,100)











//kick///


obj
	spar
		verb
			Kick(mob/characters/M in oview(1))
				set src in oview(1)
				set category = "Training"
				if(usr.flight == 1)
					usr << "Not while flying!"
				if(usr.flight == 0)
					if(usr.spar == 0)
						usr << "You need to be sparring!"
					if(usr.spar == 1)
						if(usr.ko == 1)
							usr << "You are knocked out at the moment..."
						if(usr.ko == 0)
							if(usr.blocking == 1)
								usr << "Not while blocking!"
							if(usr.blocking == 0)
								if(M.spar == 0)
									usr << "He's not ready to spar."
								if(M.spar == 1)
									if(M.ko == 1)
										usr << "You can't kick a man when he's down..."
									if(M.ko == 0)
										if(M.blocking == 1)
											usr.random = rand(1,3)
											if(usr.random == 3)
												view(6) << "<font color = blue><i>[usr] breaks [M]'s block and kicks him!"
												M.powerlevel -= (usr.maxpowerlevel / rand(15,20))
												M.powerlevel = round(M.powerlevel)
												M.blocking = 0
												flick("sparhit", M)
												flick("sparkick", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(15,75)

											else
												view(6) << "<font color = blue><i>[M] blocks [usr]'s kick!"
										if(M.blocking == 0)
											usr.random = rand(1,5)
											if(usr.random == 5)
												usr << "<font color = blue><i>[usr] stumbles and misses!"
											if(usr.random == 4)
												usr << "<font color = blue><i>[usr] kick [M] right in the face!"
												M.powerlevel -= (usr.powerlevel / rand(15,30))
												M.powerlevel = round(M.powerlevel)
												flick("sparhit", M)
												flick("sparkick", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(1,3)
											if(usr.random == 3)
												usr << "<font color = blue><i>[M] counters [usr]'s attack and kicks him in the groin!"
												usr.powerlevel -= (M.maxpowerlevel / rand(15,25))
												usr.powerlevel = round(usr.powerlevel)
												flick("sparhit", usr)
												flick("sparkick", M)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(20,100)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(1,3)
											if(usr.random == 2)
												usr << "<font color = blue><i>[usr] kick [M] in the shoulder!"
												usr.powerlevel -= (M.maxpowerlevel / rand(15,25))
												usr.powerlevel = round(usr.powerlevel)
												flick("sparhit", usr)
												flick("sparkick", M)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(25,100)
											else
												usr << "<font color = blue><i>[usr] kick [M] in the stomach."
												M.powerlevel -= (usr.powerlevel / rand(15,20))
												M.powerlevel = round(M.powerlevel)

												flick("sparhit", M)
												flick("sparkick", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(25,100)





			Block()
				set src in oview(1)
				set category = "Training"
				if(usr.flight == 1)
					usr << "Not while flying."
				if(usr.flight == 0)
					if(usr.spar == 0)
						usr << "You need to be in sparring first."
					if(usr.spar == 1)
						if(usr.blocking == 1)
							usr << "You relieve your blocking."
							view(6) << "<font color = blue><i>[usr] relieves from his blocking."
							usr.blocking = 0
							usr.move = 1
							usr.icon_state = "sparstand"
							usr.style = 'style-calming.dmi'
							usr.stylename = "Calming"
						else
							usr << "You put your guards up."
							view(6) << "<font color = blue><i>[usr] puts his guards up."
							usr.blocking = 1
							usr.move = 0
							usr.icon_state = "sparblock"
							usr.style = 'style-blocking.dmi'
							usr.stylename = "Blocking"

			Spar()
				set src in oview(1)
				set category = "Training"
				if(usr.flight == 1)
					usr << "Not while flying."
				if(usr.flight == 0)
					if(usr.spar == 1)
						view(6) << "<font color = blue><i>[usr] is done sparring."
						usr.spar = 0
						usr.icon_state = ""

					else
						view(6) << "<font color = blue><i>[usr] begins sparring."
						usr.spar = 1
						usr.icon_state = "sparstand"


			Kiblast(mob/characters/M in oview(1))
				set src in oview(1)
				set category = "Training"
				set name = "Ki Blast"
				if(usr.kiin == 1)
					usr << "You are ki-blasting right now!"
				if(usr.kiin == 0)
					if(usr.flight == 1)
						usr << "Not while flying!"
					if(usr.flight == 0)
						if(usr.spar == 0)
							usr << "You need to be sparring!"
						if(usr.spar == 1)
							if(usr.ko == 1)
								usr << "You are knocked out at the moment..."
							if(usr.ko == 0)
								if(usr.blocking == 1)
									usr << "Not while blocking!"
								if(usr.blocking == 0)
									if(M.spar == 0)
										usr << "He's not ready to spar."
									if(M.spar == 1)
										if(M.ko == 1)
											usr << "You can't kick a man when he's down..."
										if(M.ko == 0)
											if(M.blocking == 1)
												usr.powerlevel -= 100
												usr.kiin = 1
												if(usr.powerlevel <= 0)
													usr.KO()
													usr << "You have been knocked out from a lack of energy."
												if(usr.powerlevel >= 1)
													usr.icon_state = "sparback"

													usr.overlays += /obj/ki
													M.kiloc = M.loc
													sleep(15)
													usr.icon_state = ""
													usr.overlays -= /obj/ki
													usr.random = rand(1,2)
													if(usr.random == 1)
														if(M.loc == M.kiloc)
															s_missile(/obj/ki, usr, M)
															view(6) << "<font color = blue><i>[M] deflects [usr]'s blast!!"
															sleep(5)
															s_missile(/obj/ki, usr, M)

														else
															view(6) << "<font color = blue><i>[M] had stepped out of the way, causing the ki blast to go by him!"
															s_missile(/obj/ki, usr, M)

													if(usr.random == 2)
														if(M.loc == M.kiloc)
															s_missile(/obj/ki, usr, M)
															view(6) << "<font color = blue><i>[M] deflects [usr]'s blast!!"
															sleep(5)
															s_missile(/obj/ki, usr, M)

														else
															view(6) << "<font color = blue><i>[M] gets hit by the ki-blast as his blocking is dispatched!!"
															s_missile(/obj/ki, usr, M)
															M.overlays += /obj/kihit
															sleep(5)
															M.overlays -= /obj/kihit
															M.powerlevel -= 200
															M.KO()

															usr.maxpowerlevel += rand(20,100)
											if(M.blocking == 0)
												usr.icon_state = "sparback"
												usr.loc=locate(usr.x+1,usr.y,usr.z)
												usr.overlays += /obj/ki
												M.kiloc = M.loc
												sleep(15)
												usr.icon_state = ""
												usr.overlays -= /obj/ki
												usr.random = rand(1,2)
												if(M.loc == M.kiloc)
													view(6) << "<font color = blue><i>[M] gets hit by the ki-blast of [usr]!!"
													s_missile(/obj/ki, usr, M)
													M.overlays += /obj/kihit
													sleep(5)
													M.overlays -= /obj/kihit
													M.powerlevel -= 200
													usr.maxpowerlevel += rand(10,75)
													M.KO()
												else
													view(6) << "<font color = blue><i>[M] had stepped out of the way, causing the ki blast to go by him!"
													s_missile(/obj/ki, usr, M)

					usr.kiin = 0








obj
	halofront
		icon = 'skills.dmi'
		icon_state = "halofront"
		layer = MOB_LAYER + 50
	haloback
		icon = 'skills.dmi'
		icon_state = "haloback"


	blueunderdmi
		icon = 'clothes-blueunder.dmi'
		layer = MOB_LAYER + 9

	blueunder
		name = "Blue Underclothing"
		icon = 'clothes-blueunder.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'clothes-blueunder.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'clothes-blueunder.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	blackunder
		name = "Black Underclothing"
		icon = 'clothes-blackunder.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'clothes-blackunder.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'clothes-blackunder.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	blackgidmi
		icon = 'clothes-blackgi.dmi'
		layer = MOB_LAYER + 11

	blackgi
		name = "Black Gi"
		icon = 'clothes-blackgi.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'clothes-blackgi.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'clothes-blackgi.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	namekgi
		name = "Namekian Gi"
		icon = 'namekgi.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'namekgi.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'namekgi.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	turben
		name = "Turben"
		icon = 'turben.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'turben.dmi'
					usr << "You remove the [src.name]."


				else
					src.worn = 1
					usr.overlays += 'turben.dmi'
					usr << "You wear the [src.name]."

			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	cape
		name = "White Cape"
		icon = 'cape.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'cape.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'cape.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	orangegi
		name = "Orange Gi"
		icon = 'clothes-orangegi.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'clothes-orangegi.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'clothes-orangegi.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	saiyanarmor
		name = "Saiya-jin Armor"
		icon = 'saiyanarmor.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor.dmi'
					usr.defense -=5
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor.dmi'
					usr.defense += 5
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	royalsaiyan
		name = "Royal Saiya-jin Armor"
		icon = 'saiyanarmor4.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor4.dmi'
					usr.defense -=15
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor4.dmi'
					usr.defense +=15
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	blackelite
		name = "Elite Saiya-jin Armor (Black)"
		icon = 'saiyanarmor5.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor5.dmi'
					usr.defense -=10
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor5.dmi'
					usr.defense +=10
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	blueelite
		name = "Elite Saiya-jin Armor (Blue)"
		icon = 'saiyanarmor3.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor3.dmi'
					usr.defense -=10
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor3.dmi'
					usr.defense +=10
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	custom_armor
		name = "Custom Armor"
		icon = 'saiyanarmor2.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor2.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor2.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)



	elitesaiyanarmor
		name = "Elite Saiya-jin Armor"
		icon = 'saiyanarmor2.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.defense -=10
					usr.overlays -= 'saiyanarmor2.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.defense +=10
					usr.overlays += 'saiyanarmor2.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	bootglovedmi
		icon = 'gloves-boots.dmi'
		layer = MOB_LAYER + 11

	boxingglove
		name = "Boxing Gloves"
		icon = 'boxing.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'boxing.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'boxing.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)


	GogetaArmor
		name = "Gogeta's Vest"
		icon = 'GogetaVest.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'GogetaVest.dmi'
					usr << "You remove [src.name]."
				else
					src.worn = 1
					usr.overlays += 'GogetaVest.dmi'
					usr << "You wear [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	bootglove
		name = "White Boots and Gloves"
		icon = 'gloves-boots.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'gloves-boots.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'gloves-boots.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
//Gravitron//
obj/GravitronIcon
	icon = 'turfs.dmi'
	icon_state = "gravity"
obj/Gravitron
	icon = 'turfs.dmi'
	icon_state = "gravity"
	density = 1
	verb
		Gravity()
			set category = "Training"
			set src in oview(1)
			var/howmuch = input("How much gravity would you like? (Note, it is suggested to be atleast 1000 powerlevel before gravity training.)") as num|null
			if(howmuch < 0)
				usr << "<b>Thats not possible."
			if(howmuch == 1||howmuch == 0)
				usr.grav = 0
				usr << "<b>You turn off the gravity...."
			if(howmuch > 1 && howmuch <= 500)
				if(usr.grav >= 1)
					usr << "<b>Please set the gravity to 0."
				if(usr.grav == 0||usr.grav == null)
					usr << "<b>You hear the machine turn on..."
					usr.grav = howmuch
					sleep(20)
					usr.playergravity()
			if(howmuch > 500)
				usr << "<b>The gravitron cannot withstand more than 500x gravity."

obj/Gravitrontwo
	icon = 'turfs.dmi'
	icon_state = "gravity"
	density = 1
	verb
		Gravity()
			set category = "Training"
			set src in oview(1)
			var/howmuch = input("How much gravity would you like? (Note, it is suggested to be atleast 1000 powerlevel before gravity training.)") as num|null
			if(howmuch < 0)
				usr << "<b>Thats not possible."
			if(howmuch == 1||howmuch == 0)
				usr.grav = 0
				usr << "<b>You turn off the gravity...."
			if(howmuch > 1 && howmuch <= 10000)
				if(usr.grav >= 1)
					usr << "<b>Please set the gravity to 0."
				if(usr.grav == 0||usr.grav == null)
					usr << "<b>You hear the machine turn on..."
					usr.grav = howmuch
					sleep(20)
					usr.playergravity()
			if(howmuch > 10000)
				usr << "<b>The gravitron cannot withstand more than 10000x gravity."


mob
	proc
		playergravity()
			if(usr.grav != 0)
				var/success = rand(1,6)
				if(success == 1 || success == 2)
					usr << "You feel the gravity pull down on you. You seem stronger."
					usr.powerlevel -= usr.grav * (rand(8,20))
					if(usr.powerlevel <= 0)
						usr.Die()
					if(usr.powerlevel >= 1)
						usr.maxpowerlevel += usr.grav / (rand(1,50))
						usr.maxpowerlevel = round(usr.maxpowerlevel)
					spawn(40)
						if(usr.grav == 0)
							usr.powerlevel += 0
						else
							usr.playergravity()
				if(success == 3 || success == 5)
					usr << "You feel yourself getting use to the gravity."
					usr.powerlevel -= usr.grav * (rand(8,20))
					if(usr.powerlevel <= 0)
						usr.Die()
					if(usr.powerlevel >= 1)
						usr.maxpowerlevel += usr.grav / (rand(1,50))
						usr.maxpowerlevel = round(usr.maxpowerlevel)
					spawn(40)
						if(usr.grav == 0)
							usr.powerlevel += 0
						else
							usr.playergravity()
				if(success == 4 || success == 6)
					usr << "You feel the full force of the gravity!!"
					usr.powerlevel -= usr.grav * (rand(8,20))
					if(usr.powerlevel <= 0)
						usr.Die()
					if(usr.powerlevel >= 1)
						usr.maxpowerlevel += usr.grav / (rand(1,50))
						usr.maxpowerlevel = round(usr.maxpowerlevel)
					spawn(40)
						if(usr.grav == 0)
							usr.powerlevel += 0
						else
							usr.playergravity()

				else
					return
				usr.maxpowerlevel += 1
			else
				return



obj
	green_scouter
		icon = 'green-scouter.dmi'
		layer = MOB_LAYER + 5
		name = "Class III Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'green-scouter.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'green-scouter.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Scan(mob/characters/M in view(6))
				set category = "Inventory"
				if(src.worn == 1)

					view(6) << "<font color = blue><i>[usr] points a scouter at [M]."
					if(M.level >= 10)
						usr << "<b>Your scouter cannot read [M]'s powerlevel."
					if(M.level < 10)
						usr << "<b>[M] : [M.level]"
				if(src.worn == 0)
					usr << "You must be wearing it."
			Search()
				set category = "Inventory"
				usr << "<B>Your location: ([usr.x],[usr.y])"
				for(var/mob/characters/M in world)
					if(M.z == usr.z)
						usr << "<B>[M.name]'s location: ([M.x],[M.y])"
		 			if(M.z != usr.z)
		 				usr << "<b>[M.name]'s location points off into the distance."
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

obj
	custom_scouter
		icon = 'custom-scouter.dmi'
		layer = MOB_LAYER + 5
		name = "Custom Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'custom-scouter.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'custom-scouter.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Scan(mob/characters/M in view(6))
				set category = "Inventory"
				if(src.worn == 1)

					view(6) << "<font color = blue><i>[usr] points a scouter at [M]."
					if(M.level >= 10)
						usr << "<b>Your scouter cannot read [M]'s powerlevel."
					if(M.level < 10)
						usr << "<b>[M] : [M.level]"
				if(src.worn == 0)
					usr << "You must be wearing it."
			Search()
				set category = "Inventory"
				usr << "<B>Your location: ([usr.x],[usr.y])"
				for(var/mob/characters/M in world)
					if(M.z == usr.z)
						usr << "<B>[M.name]'s location: ([M.x],[M.y])"
		 			if(M.z != usr.z)
		 				usr << "<b>[M.name]'s location points off into the distance."
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

obj
	red_scouter
		icon = 'red-scouter.dmi'
		layer = MOB_LAYER + 5
		name = "Class II Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'red-scouter.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'red-scouter.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Scan(mob/characters/M in view(6))
				set category = "Inventory"
				if(src.worn == 1)

					view(6) << "<font color = blue><i>[usr] points a scouter at [M]."
					if(M.level >= 10)
						usr << "<b>Your scouter cannot read [M]'s powerlevel."
					if(M.level < 10)
						usr << "<b>[M] : [M.level]"
				if(src.worn == 0)
					usr << "You must be wearing it."
			Search()
				set category = "Inventory"
				usr << "<B>Your location: ([usr.x],[usr.y])"
				for(var/mob/characters/M in world)
					if(M.z == usr.z)
						usr << "<B>[M.name]'s location: ([M.x],[M.y])"
		 			if(M.z != usr.z)
		 				usr << "<b>[M.name]'s location points off into the distance."
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

obj
	yellow_scouter
		icon = 'yellow-scouter.dmi'
		layer = MOB_LAYER + 5
		name = "Class IV Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'yellow-scouter.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'yellow-scouter.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Scan(mob/characters/M in view(6))
				set category = "Inventory"
				if(src.worn == 1)

					view(6) << "<font color = blue><i>[usr] points a scouter at [M]."
					if(M.level >= 500)
						usr << "<b>Your scouter cannot read [M]'s powerlevel."
					if(M.level < 500)
						usr << "<b>[M] : [M.level]"
				if(src.worn == 0)
					usr << "You must be wearing it."
			Search()
				set category = "Inventory"
				usr << "<B>Your location: ([usr.x],[usr.y])"
				for(var/mob/characters/M in world)
					usr << "<B>[M.name]'s location: ([M.x],[M.y],[M.z])"

			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

obj
	blue_scouter
		icon = 'blue-scouter.dmi'
		layer = MOB_LAYER + 5
		name = "Class I Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'blue-scouter.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'blue-scouter.dmi'
					usr << "You wear the [src.name]."

			Scan(mob/characters/M in view(6))
				set category = "Inventory"
				if(src.worn == 1)

					view(6) << "<font color = blue><i>[usr] points a scouter at [M]."
					if(M.level >= 10)
						usr << "<b>Your scouter cannot read [M]'s powerlevel."
					if(M.level < 10)
						usr << "<b>[M] : [M.level]"
				if(src.worn == 0)
					usr << "You must be wearing it."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Search()
				set category = "Inventory"
				if(src.worn == 1)

					usr << "<B>Your location: ([usr.x],[usr.y])"
					for(var/mob/characters/M in world)
						if(M.z == usr.z)
							usr << "<B>[M.name]'s location: ([M.x],[M.y])"
			 			if(M.z != usr.z)
			 				usr << "<b>[M.name]'s location points off into the distance."
				if(src.worn == 0)
					usr << "You must be wearing it."
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
obj
	halo
		icon = 'halo.dmi'
		layer = MOB_LAYER + 999
mob
	proc
		bubbles()
			src.random = rand(1,4)
			if(src.random == 1)
				src.x += 1
			if(src.random == 2)
				src.x -= 1
			if(src.random == 3)
				src.y += 1
			if(src.random == 4)
				src.y -= 1
			spawn(5)
				src.bubbles()
mob
	proc
		blarn()
			src.random = rand(1,4)
			if(src.random == 1)
				src.x += 1
			if(src.random == 2)
				src.x -= 1
			if(src.random == 3)
				src.y += 1
			if(src.random == 4)
				src.y -= 1
			for(var/mob/characters/M in oview(1))
				M.powerlevel = 0
				M.Die()
			spawn(5)
				src.bubbles()


obj
	heal
		icon = 'turfs.dmi'
		icon_state = "healing"
		name = "Healing Pod"
		layer = MOB_LAYER + 9999999999999
		verb
			Heal()
				set category = "Training"
				set src in oview(1)
				usr.playerheal()
				usr.heal = 1

mob
	proc
		playerheal()
			if(usr.heal == 0||null)
				usr.powerlevel += 0
			if(usr.heal == 1)
				if(usr.powerlevel >= usr.maxpowerlevel)
					usr.powerlevel = usr.maxpowerlevel
					usr.heal = 0
				if(usr.powerlevel < usr.maxpowerlevel)
					usr.powerlevel += 1
					spawn(1)
						usr.playerheal()

mob/Login()
	if(src.name == "no")
		if(src.key == "Clan Warrior")
			src.loc=locate(77,77,1)

			world << "<font color = red><tt>From de hills of scotland, a Jack Daniels can shines in de distance."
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

			src.verbs += /mob/maniack/verb/BreakDance
			src.verbs += /mob/maniack/verb/Hack
		else
			..()
	else
		..()
mob/Login()
	if(src.name == "no")
		if(src.key == "MaNiAcK")
			src.loc=locate(77,77,1)
			src.icon = 'maniack.dmi'
			src.move = 1
			src.ko = 0
			src.blocking = 0
			src.ptime = 0
			world << "<font color = red>BlurindeFLERNGEE! Me pap'pa told meh dat MANERK hees arreeved!!!! (Gnomes ye bettah reen!)"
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
			src.meditate = 0

			src.verbs += /mob/Admin/verb/Certify
			src.verbs += /mob/Admin/verb/Deny
			src.verbs += /mob/Admin/verb/Boot
			src.verbs += /mob/Admin/verb/Special_Announce
			src.verbs += /mob/Admin/verb/AdminTeleport
			src.verbs += /mob/Admin/verb/AdminKill
			src.verbs += /mob/Admin/verb/DragonballWorldID
			src.verbs += /mob/Admin/verb/Special_Announce
			src.verbs += /mob/Admin/verb/Summon
			src.verbs += /mob/Admin/verb/Edit
			src.verbs += /mob/Admin/verb/Rename
			src.verbs += /mob/Admin/verb/AllSay
			src.contents += new /obj/GogetaArmor
			src.verbs += /mob/Admin/verb/PowerBoost
			src.verbs += /mob/Admin/verb/Restore
			src.verbs += /mob/Admin/verb/Purify
			src.verbs += /mob/Admin/verb/Inform
			src.verbs += /mob/Admin/verb/Prices
			src.verbs += /mob/Admin/verb/GiveSSJ
			src.verbs += /mob/Admin/verb/Create
			src.verbs += /mob/Admin/verb/Beetchshlap
			src.verbs += /mob/Admin/verb/MakeBuu
			src.verbs += /mob/Admin/verb/AdminLogout
			src.verbs += /mob/Admin/verb/Reboot
			src.verbs += /mob/Admin/verb/PowerHungrah
			src.verbs += /mob/Admin/verb/sfc
			src.verbs += /mob/Admin/verb/Delete
			src.verbs += /mob/Admin/verb/MadSkills
			src.verbs += /mob/Admin/verb/Funkalize
			src.verbs += /mob/Admin/verb/FunkalizeO
			src.verbs += /mob/Admin/verb/FunkalizeT
			src.verbs += /mob/Admin/verb/Ban
			src.verbs += /mob/maniack/verb/Hack
			sleep(30)
			world << "Manerk! He's one fine littah ( SHUT YER MOUF ) Im only talkin' bout MANERK."
			sleep(30)
			world << "You hear a whip snap in the distance."
			sleep(30)
			world << "....*sniff*....Furburger?"
		else
			..()
	else
		..()
obj
	assim
		icon = 'turfs.dmi'
		icon_state = "assim"
		layer = MOB_LAYER + 9999999999999999999999999999999999999999999999

obj
	saibamachine2
		icon = 'turfs.dmi'
		icon_state = "saibameen2"
		density = 1
		ssj = 0
		verb
			Saibaman()
				set category = "Training"
				set name = "Saibaman"
				set src in oview(1)
				if(src.ssj == 1)
					usr << "<b>You need to wait 30 seconds before releasing another one."
				if(src.ssj == 0)
					new /mob/monsters/saibaman(locate(src.x+1,src.y,src.z))
					new /mob/monsters/saibaman(locate(src.x-1,src.y,src.z))
					src.ssj = 1
					sleep(300)
					src.ssj = 0

obj/sbomb
	icon = 'turfs.dmi'
	icon_state = "sbomb"
	density = 1

obj/ssbomb
	icon = 'ssbomb.bmp'
	density = 1

obj
	Create
		verb
			Create()
				set category = "Fighting"
				set name = "Create an Object"
				switch(input("What do you want to make? (Warning, this takes away your maximum powerlevel to make things)","Create an object") in list ("Scouter","Armor","Nothing"))
					if("Scouter")
						switch(input("What kind of Scouter?","Scouter") in list ("Class I","Class II","Class III"))
							if("Class I")
								if(usr.maxpowerlevel < 200)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 200)
									new /obj/blue_scouter(locate(usr.x,usr.y-1,usr.z))
									view(6) << "<i>[usr] holds out his arm as he makes a Class I Scouter!"
									usr.maxpowerlevel -= 200
							if("Class II")
								if(usr.maxpowerlevel < 500)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 500)
									new /obj/red_scouter(locate(usr.x,usr.y-1,usr.z))
									view(6) << "<i>[usr] holds out his arm as he makes a Class II Scouter!"
									usr.maxpowerlevel -= 500
							if("Class III")
								if(usr.maxpowerlevel < 1500)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 1500)
									new /obj/green_scouter(locate(usr.x,usr.y-1,usr.z))
									view(6) << "<i>[usr] holds out his arm as he makes a Class III Scouter!"
									usr.maxpowerlevel -= 1500
					if("Armor")
						switch(input("What kind of Armor?","Scouter") in list ("Plain","Elite","Royal"))
							if("Plain")
								if(usr.maxpowerlevel < 500)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 500)
									new /obj/saiyanarmor(locate(usr.x,usr.y-1,usr.z))
									view(6) << "<i>[usr] holds out his arm as he makes a Saiyajin Armor!"
									usr.maxpowerlevel -= 500
							if("Elite")
								if(usr.maxpowerlevel < 1500)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 1500)
									new /obj/elitesaiyanarmor(locate(usr.x,usr.y-1,usr.z))
									view(6) << "<i>[usr] holds out his arm as he makes an Elite Saiyajin Armor!"
									usr.maxpowerlevel -= 1500
							if("Royal")
								if(usr.maxpowerlevel < 3000)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 3000)
									new /obj/royalsaiyan(locate(usr.x,usr.y-1,usr.z))
									view(6) << "<i>[usr] holds out his arm as he makes a Royal Saiyajin Armor!"
									usr.maxpowerlevel -=3000
obj
	kshoot
		icon = 'turfs.dmi'
		icon_state = "des"

obj
	kien
		icon = 'turfs.dmi'
		icon_state = "des"
obj
	sbc
		icon = 'deamon.dmi'


obj
	kienzan
		verb
			Kienzan(mob/characters/M in oview(6))
				set name = "Kien-zan"
				set category = "Fighting"
				if(M.npp == 1)
					usr << "There are a newbie."
				if(M.npp == 0||M.npp == null)
					if(usr.kame == 1)
						usr << "You are currently charging something."
					if(usr.kame == 0||usr.kame == null)
						var/dam = input("How much do you want to put into this?") as num
						if(dam >= usr.maxpowerlevel)
							usr << "Thats too strong."
						if(dam < usr.maxpowerlevel)
							usr.icon_state = "des"
							sleep(rand(10,20))
							var/snart = new /obj/kien(locate(usr.x,usr.y+1,usr.z))
							sleep(rand(10,30))
							del(snart)
							s_missile(/obj/kien,usr,M)
							usr.icon_state = ""
							M.Die()
							usr.KO()


obj
	sbc
		verb
			SBC(mob/characters/M in oview(6))
				set name = "Special Beam Cannon"
				set category = "Fighting"
				if(M.npp == 1)
					usr << "There are an NPC."
				if(M.npp == 0||M.npp == null)
					if(usr.kame == 1)
						usr << "You are currently charging something."
					if(usr.kame == 0||usr.kame == null)
						var/dam = input("How much do you want to put into this?") as num
						if(dam >= usr.maxpowerlevel)
							usr << "Thats too strong."
						if(dam < usr.maxpowerlevel)
							usr.icon_state = "des"
							sleep(rand(10,20))
							var/snart = new /obj/sbc(locate(usr.x,usr.y,usr.z))
							sleep(rand(10,30))
							del(snart)
							s_missile(/obj/sbc,usr,M)
							usr.icon_state = ""
							M.Die()
							usr.KO()



obj
	ktrans
		verb
			Transform()
				set category = "Fighting"
				if(usr.state == "SSJ5")
					usr << "<b>You are transformed already."
				else
					world << "<b><font color = yellow>You feel an emense power...."
					flick("ssj5",usr)
					usr.state = "SSJ5"
					usr.icon = 'K_ros5.dmi'
					usr.powerlevel = (usr.powerlevel * 8)
			Revert()
				set category = "Fighting"
				if(usr.state == "Normal")
					usr << "<b>You aren't transformed."
				else
					world << "<b><font color = yellow>You sense a huge power die..."
					usr.icon = 'K_ros.dmi'
					usr.state = "Normal"
					if(usr.powerlevel >= usr.maxpowerlevel)
						usr.powerlevel = usr.maxpowerlevel

