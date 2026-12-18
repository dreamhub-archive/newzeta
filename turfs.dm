turf
	var
		ack
turf
	sfac
		icon = 'sfac.bmp'
		density = 1
	redblue
		icon = 'turfs.dmi'
		icon_state = "redblue"
	flag
		icon = 'turfs.dmi'
		icon_state = "flag"
		density = 1
		verb
			Salute()
				set category = "Fighting"
				view(6) << "<font color = red>[usr]<font color = white> salutes</font color = blue> to<font color = red> the <font color = white>American<font color = blue> flag<font color = white>."

	pole
		icon = 'turfs.dmi'
		icon_state = "pole"
		density = 1
		verb
			Salute()
				set category = "Fighting"
				view(6) << "<font color = red>[usr]<font color = white> salutes</font color = blue> to<font color = red> the <font color = white>American<font color = blue> flag<font color = white>."

	grass
		icon = 'DWOturfs.dmi'
		icon_state = "grass"
		density = 0
	fence
		icon = 'DWOturfs.dmi'
		icon_state = "fence"
		density = 1
	fence2
		icon = 'DWOturfs.dmi'
		icon_state = "fencesand"
		density = 1
	bridgeone
		icon = 'DWOturfs.dmi'
		icon_state = "bridge"
		density = 0
	bridegetwo
		icon = 'DWOturfs.dmi'
		icon_state = "bridgeh"
		density = 0
	woodfloor
		icon = 'DWOturfs.dmi'
		icon_state = "woodfloor"
		density = 0

	tree
		icon = 'DWOturfs.dmi'
		icon_state = "tree"
		density = 1

	mountain
		icon = 'DWOturfs.dmi'
		icon_state = "hill"
		density = 1
	outoftownone
		Enter()
			usr.loc=locate(42,119,12)
			usr << sound('w1000b.mid')
	outoftownTHREE
		Enter()
			usr.loc=locate(59,80,12)
			usr << sound('w1000b.mid')
	sandbridgeGOTO
		Enter()
			usr << sound('kirbydynabcastle.mid')
			usr.loc=locate(22,44,13)
	sandbridgeGOTO2
		Enter()
			usr << sound('kirbydynabcastle.mid')
			usr.loc=locate(22,2,13)

	sandbridgeLEAVE
		Enter()
			usr << sound('w1000b.mid')
			usr.sand = 0
			usr.loc=locate(66,55,12)
	sandbridgeLEAVE2
		Enter()
			usr << sound('Z64gerudo2.mid')
			usr.sand = 1
			usr.loc=locate(65,44,12)


	brokenbridgeGOTO
		Enter()
			usr.loc=locate(104,149,13)

	brokenbridgeLEAVE
		Enter()
			usr.loc=locate(24,67,13)
	brokenbridgeGOTO2
		Enter()
			usr.loc=locate(105,115,13)

	brokenbridgeLEAVE2
		Enter()
			usr.loc=locate(59,74,12)

	gototownone
		icon = 'DWOturfs.dmi'
		icon_state = "town"
		density = 0
		Enter()
			usr.loc=locate(41,117,13)
			usr << sound('chocofarm.mid')

	gototownDEAD
		icon = 'DWOturfs.dmi'
		icon_state = "town"
		density = 0
		Enter()
			usr.loc=locate(106,72,13)
			usr << sound('city-dead.mid')
			usr.narret = 1
			alert("What,........?")
	gototownTHREE
		icon = 'DWOturfs.dmi'
		icon_state = "town"
		density = 0
		Enter()
			usr.loc=locate(15,98,13)
			usr.zalzak = 1
			usr << sound('townmusic.mid')
	gotoinnthing
		icon = 'DWOturfs.dmi'
		icon_state = "1building"
		density = 0
		Enter()
			usr.loc=locate(88,91,13)
			usr << sound('Ff3town.mid')

	gotoinnTWO
		icon = 'DWOturfs.dmi'
		icon_state = "1building"
		density = 0
		Enter()
			usr.loc=locate(115,90,13)
			usr << sound('chocofarm.mid')

	gotoboatthing
		icon = 'DWOturfs.dmi'
		icon_state = "1building"
		density = 0
		Enter()
			usr.loc=locate(54,78,13)
			usr << sound('boat.mid')
	outofboatthing
		density = 0
		Enter()
			usr.loc=locate(66,81,12)
			usr << sound('w1000b.mid')

	gotoboatthing2
		icon = 'DWOturfs.dmi'
		icon_state = "1building"
		density = 0
		Enter()
			usr.loc=locate(61,39,13)
			usr << sound('boat.mid')
	outofboatthing2
		density = 0
		Enter()
			usr.loc=locate(72,64,12)
			usr << sound('w1000b.mid')

	outofDEADCITY
		density = 0
		Enter()
			usr.loc=locate(63,58,12)
			usr << sound('w1000b.mid')

	outofinnthing
		density = 0
		Enter()
			usr.loc=locate(63,105,12)
			usr << sound('w1000b.mid')

	outofinnTWO
		density = 0
		Enter()
			usr.loc=locate(67,55,12)
			usr << sound('w1000b.mid')
	InnSign
		icon = 'DWOturfs.dmi'
		icon_state = "innsign"
		density = 1
	WeaponSign
		icon = 'DWOturfs.dmi'
		icon_state = "weaponsign"
		density = 1
	FoodSign
		icon = 'DWOturfs.dmi'
		icon_state = "food"
		density = 1
	FoodTable
		icon = 'DWOturfs.dmi'
		icon_state = "table"
		density = 1
	counter
		icon = 'DWOturfs.dmi'
		icon_state = "counter"
		density = 1
	gravestone
		icon = 'gravestone.dmi'
		density = 1
		verb
			ReadTombstone()
				set category = "Communication"
				set name = "Read Tombstone"
				view(6) << "<font color = red>[usr] sees the grave of Fighter1, Kujila's first mob...."

	buildingtop
		icon = 'turfs.dmi'
		icon_state = "buildingtop"
		density = 1
	buildingside
		icon = 'turfs.dmi'
		icon_state = "buildingside"
		density = 1

	saibamachine
		icon = 'turfs.dmi'
		icon_state = "saibameen"
		density = 1
	flowers
		icon = 'turfs.dmi'
		icon_state = "flowers"
	bloodpong
		icon = 'turfs.dmi'
		icon_state = "bloodpond"
		density = 1
	cctop
		icon = 'turfs.dmi'
		icon_state = "cctop"
		density = 1
	fromgero
		Enter()
			usr.loc=locate(56,104,3)
			usr.density = 1
			usr.icon_state = ""
	togero
		Enter()
			usr.loc=locate(16,135,1)
			usr.density = 1
			usr.icon_state = ""
	wetoon
		Enter()
			usr.loc=locate(94,108,2)
			usr.density = 1
			usr.flight = 0
			usr.icon_state = ""
			usr << "<b>What?  A way out of eternal damnation?</b>"
	ccside
		icon = 'turfs.dmi'
		icon_state = "ccside"
		density = 1
	sparleave
		Enter()
			usr.icon_state = ""
			usr.spar = 0
			return 1
	window
		icon = 'turfs.dmi'
		icon_state = "window"

	ngrass
		icon = 'turfs.dmi'
		icon_state = "ngrass"
	TITLE_SCREEN
		icon = 'GOKU-TITLE.bmp'
		density = 1
	nwater
		icon = 'turfs.dmi'
		icon_state = "nwater"
		density = 1
	stones
		icon = 'turfs.dmi'
		icon_state = "stones"
		density = 0
	water
		icon = 'turfs.dmi'
		icon_state = "water"
		density = 1
	cliff
		icon = 'turfs.dmi'
		icon_state = "cliff"
		density = 1
	tabler
		icon = 'turfs.dmi'
		icon_state = "tabler"
		density = 1
	tablel
		icon = 'turfs.dmi'
		icon_state = "tablel"
		density = 1
	whitefloor
		icon = 'turfs.dmi'
		icon_state = "whitefloor"
		density = 0
	sidewalkn
		icon = 'turfs.dmi'
		icon_state = "sidewalkn"
		density = 0
	sword
		icon = 'turfs.dmi'
		icon_state = "sword"
		density = 0
	sidewalke
		icon = 'turfs.dmi'
		icon_state = "sidewalke"
		density = 0
	sidewalkne
		icon = 'turfs.dmi'
		icon_state = "sidewalkne"
		density = 0
	sidewalknw
		icon = 'turfs.dmi'
		icon_state = "sidewalknw"
		density = 0
	sidewalkse
		icon = 'turfs.dmi'
		icon_state = "sidewalkse"
		density = 0
	sidewalksw
		icon = 'turfs.dmi'
		icon_state = "sidewalksw"
		density = 0
	grayfloor
		icon = 'turfs.dmi'
		icon_state = "grayfloor"
		density = 0
	waterfall
		icon = 'turfs.dmi'
		icon_state = "waterfall"
		density = 0
	cliffopening
		icon = 'turfs.dmi'
		icon_state = "cliffopening"
		density = 0
	cloudtwo
		icon = 'turfs.dmi'
		icon_state = "cloud2"
		density = 1
	sand
		icon = 'turfs.dmi'
		icon_state = "sand"
		density = 0
	sign
		icon = 'sign.bmp'
		density = 1
	ketchupislandsign
		icon = 'ketchupisland.bmp'
		density = 1
	maniacktreetop
		icon = 'turfs.dmi'
		icon_state = "maniacktree"
		layer = MOB_LAYER + 99
		density = 0
	maniacktreetrunktop
		icon = 'turfs.dmi'
		icon_state = "maniacktree3"
		layer = MOB_LAYER + 99
		density = 0
	maniacktreetrunk
		icon = 'turfs.dmi'
		icon_state = "maniacktree2"
		layer = MOB_LAYER + 99
		density = 1
	maniacktreebotom
		icon = 'turfs.dmi'
		icon_state = "maniacktree4"
		layer = MOB_LAYER + 99
		density = 1
	maniackgrass
		icon = 'turfs.dmi'
		icon_state = "maniackgrass"
		density = 0
	maniacksign
		icon = 'turfs.dmi'
		icon_state = "maniacksign"
		density = 1
	stairs
		icon = 'turfs.dmi'
		icon_state = "stairs"
	black
		icon = 'turfs.dmi'
		icon_state = "black"
		density = 1
		opacity = 1
	dirt
		icon = 'turfs.dmi'
		icon_state = "dirt"
	snakeway
		icon = 'turfs.dmi'
		icon_state = "snakeway"
	snl
		icon = 'turfs.dmi'
		icon_state = "snl"
	snr
		icon = 'turfs.dmi'
		icon_state = "snr"
	snt
		icon = 'turfs.dmi'
		icon_state = "snt"
	snb
		icon = 'turfs.dmi'
		icon_state = "snb"
	cloud
		icon = 'turfs.dmi'
		icon_state = "cloud"
		density = 1
	gravleave
		Exit()
			usr.grav = 0
			return 1
	loco
		Enter()
			usr.x = 85
	loco2
		Enter()
			usr.x = 106
	loct
		Enter()
			usr.y = 116
	loct2
		Enter()
			usr.y = 137

	locenter
		Enter()
			usr.loc=locate(usr.x+2,usr.y+2, usr.z)

	locenter2
		Enter()
			usr.loc=locate(usr.x-2,usr.y-2, usr.z)

	locenter3
		Enter()
			usr.loc=locate(usr.x-2,usr.y+2, usr.z)

	locenter4
		Enter()
			usr.loc=locate(usr.x+2,usr.y-2, usr.z)

	got
		Enter()
			usr.loc=locate(95,118,2)

	enta
		Enter()
			usr.loc=locate(9,66,3)
			usr.density = 1
			usr.icon_state = ""
	enta2
		Enter()
			usr.loc=locate(10,66,3)
			usr.density = 1
			usr.icon_state = ""

	ente
		Enter()
			usr.loc=locate(68,1,4)

			usr.density = 1
			usr.icon_state = ""
	ente2
		Enter()
			usr.loc=locate(69,1,4)
			usr.density = 1
			usr.icon_state = ""
	ceev
		Enter()
			usr.loc=locate(125,140,1)
			usr.density = 1
			usr.icon_state = ""
	ceev2
		Enter()
			usr.loc=locate(3,1,3)
			usr.density = 1
			usr.icon_state = ""
	healexit
		Enter()
			usr.heal = 0
			return 1
	snow
		icon = 'turfs.dmi'
		icon_state = "snow"
	gonorth
		Enter()
			usr.loc=locate(usr.x,1,6)
	gonorth2
		Enter()
			usr.loc=locate(usr.x,150,1)

	goeast
		Enter()
			usr.loc=locate(1,usr.y,7)

	goeast2
		Enter()
			usr.loc=locate(150,usr.y,1)

	tapiontune
		Enter()
			usr << 'tapion.mid'
			return 1

	gravityenter
		icon = 'turfs.dmi'
		icon_state = "gravityenter"
		Enter()
			switch(input("Would you like to enter the Gravity Chamber?", "Gravity Chamber", text) in list ("Yes","No"))
				if("Yes")
					if(usr.zenni < 3000)
						usr << "<B>This costs 3000 zenni!"
					if(usr.zenni >= 3000)
						usr.icon_state = ""
						usr.density = 1
						usr.zenni -= 3000
						usr << "Okay! You may enter!"
						usr.loc=locate(109,17,3)
						sleep(3000)
						if(usr.dead == 0||usr.dead == null)
							usr.loc=locate(77,77,1)
							usr << "<b>Your time is up."
							usr.icon_state = ""
							usr.move = 1
						if(usr.dead == 1)
							..()


	gravityenter2
		icon = 'turfs.dmi'
		icon_state = "gravityenter"
		Enter()
			switch(input("Would you like to enter the Gravity Chamber?", "Gravity Chamber", text) in list ("Yes","No"))
				if("Yes")
					usr.icon_state = ""
					usr.density = 1
					if(usr.zenni < 3000)
						usr << "<B>This costs 3000 zenni!"
					if(usr.zenni >= 3000)
						usr.icon_state = ""
						usr.density = 1
						usr.zenni -= 3000
						usr << "Okay! You may enter!"
						usr.loc=locate(129,17,3)
						sleep(3000)
						if(usr.dead == 0||usr.dead == null)
							usr.loc=locate(77,77,1)
							usr << "<b>Your time is up."
							usr.icon_state = ""
							usr.move = 1
						if(usr.dead == 1)
							..()
	safe
		Enter()
			usr.safe = 1
			return  1
	nonsafe
		Enter()
			usr.safe = 0
			return  1


	webesaiba
		Enter()
			usr.loc=locate(usr.x,150,9)

	weentsaiba
		Enter()
			usr.loc=locate(usr.x,1,1)
//Japanese//


	dragon
		icon = 'JapaneseWords.dmi'
		icon_state = "dragon"
		density = 0
	ball
		icon = 'JapaneseWords.dmi'
		icon_state = "ball"
		density = 0

	z
		icon = 'JapaneseWords.dmi'
		icon_state = "z"
		density = 0

obj/hairstrip
	icon = 'hair_black_spikey.dmi'
	icon_state = "hairstrip"
	layer = MOB_LAYER + 10
turf
	thougrav
		Enter()
			if(usr.maxpowerlevel >= 1000000)
				usr.random = rand(1,30)
				if(usr.random == 29)
					usr << "<b>You struggle a bit because of the gravity..."
					usr.maxpowerlevel += (rand(1,2000))
				if(usr.random == 30)
					usr << "<b>You walk on this planet without a problem."

			if(usr.maxpowerlevel >= 100000 && usr.maxpowerlevel <= 1000000)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk through the gravity of this planet without a problem."
					usr.powerlevel -= (rand(1,3000))
				if(usr.random == 2)
					usr << "<b>You feel a strained walking on this planet."
					usr.stamina -= (rand(0,1))
					usr.powerlevel -= (rand(1,9000))
				if(usr.powerlevel > 0)
					usr.maxpowerlevel += (rand(0,150))
				else
					usr.KO()
					usr.loc=locate(95,117,2)
					usr << "<b>You are sent back to Kaios because this gravity is too much."

			if(usr.maxpowerlevel < 100000 && usr.maxpowerlevel >= 10001)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk through the gravity of this planet without a problem."
					usr.powerlevel -= (rand(1,5000))
				if(usr.random == 2)
					usr << "<b>You feel strained walking on this planet."
					usr.stamina -= (rand(0,3))
					usr.powerlevel -= (rand(1,30000))
				if(usr.powerlevel > 0)
					usr.maxpowerlevel += (rand(0,250))
				else
					usr.KO()
					usr.loc=locate(95,117,2)
					usr << "<b>You are sent back to Kaios because this gravity is too much."

			if(usr.maxpowerlevel < 10000)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk on the planet, feeling extremely strained.."
					usr.stamina -= (rand(0,3))
					usr.powerlevel -= (rand(1,50000))
				if(usr.random == 2)
					usr << "<b>You feel extremely strained walking on this planet."
					usr.stamina -= (rand(0,3))
					usr.powerlevel -= (rand(1,50000))
				if(usr.powerlevel > 0)
					usr.maxpowerlevel += (rand(0,1000))
				else
					usr.KO()
					usr.loc=locate(95,117,2)
					usr << "<b>You are sent back to Kaios because this gravity is too much."

			return 1
turf
	tengrav
		Enter()
			if(usr.maxpowerlevel >= 10001)
				usr.random = rand(1,50)
				if(usr.random == 49)
					usr << "<b>You struggle a bit because of the gravity..."
					usr.maxpowerlevel += 1
				if(usr.random == 50)
					usr << "<b>You walk on this planet without a problem."

			if(usr.maxpowerlevel >= 1500 && usr.maxpowerlevel <= 10000)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk through the gravity of this planet without a problem."
				if(usr.random == 2)
					usr << "<b>You feel a little strained walking on this planet."
					usr.stamina -= (rand(0,1))
				usr.maxpowerlevel += 1
				usr.KO()
			if(usr.maxpowerlevel < 1500 && usr.maxpowerlevel >= 500)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk through the gravity of this planet without a problem."
				if(usr.random == 2)
					usr << "<b>You feel strained walking on this planet."
					usr.stamina -= (rand(0,3))
				usr.maxpowerlevel += (rand(0,2))
				usr.KO()
			if(usr.maxpowerlevel < 500)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk on the planet, feeling strained.."
					usr.stamina -= (rand(0,3))
				if(usr.random == 2)
					usr << "<b>You feel extremely strained walking on this planet."
					usr.stamina -= (rand(0,3))
				usr.maxpowerlevel += (rand(0,3))
				usr.KO()
			return 1

turf
	tengravfirst
		density = 0
		Enter()
			usr << "<b>You begint to feel wierd as the gravity of this planet pulls you down."

turf
	kaioenter
		icon = 'turfs.dmi'
		icon_state = "gravityenter"
		Enter()
			usr.loc=locate(98,71,3)

turf
	kaioleave
		icon = 'turfs.dmi'
		icon_state = "gravityenter"
		Enter()
			usr.loc=locate(95,120,2)