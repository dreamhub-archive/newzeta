/***********************************************************************
*				Combat System Demo by Zagreus							*
*		Feel free to use in your world and modify as you need.			*
*			Send questions or comments to Agentdex@sega.net				*
*	Special thanks to: Tom, Deadron, Zilal, Spuzzum, Air Mapster		*
*				And everyone else who helped me on the forums			*
************************************************************************/


mob/proc
//P for player, M for mob. :) Check to see if death and reward stuff.
	npcdeathcheck(mob/P as mob, mob/M as mob)
		if (M.HP <= 0)
			usr << sound('win.mid')
			P << "You have killed the [M]!"
			if(M.race == "BOSS1")
				alert("Damn,......We.........will kill all of you,...heheh,......>>COUGH<< a.........")
				usr.killedboss = 1
				world << "<font color=lime><b><i>[P] has killed the Saiya-jin Soldier Boss!</b></i></font>"
			//usr << sound('FF7Death Battle.wav')
			usr.inabattle = 0
			P.exp += M.expreward
			alert(P, "You gain [M.expreward] exp and [M.wealthreward] money,", "Victory!")
			P.zenni += M.wealthreward
			if(usr.sand == 0||usr.sand == null)
				usr << sound('w1000b.mid')
			if(usr.sand == 1)
				usr <<sound('Z64gerudo2.mid')
			usr.icon_state = ""
			usr.move = 1
			usr.clik = 0
			sleep(5)
			endbattle(P)
			del (M)
		//NPC is still alive, so attack.
		else
			npcattack1(P, M)



//reverse of the above, 1/2 exp loss penalty.
	playerdeathcheck(mob/P as mob, mob/M as mob)
		if (P.HP <=0)
			alert (P, "You have been killed by the [M]!")
			world << "<b><font color=lime>The [M] has killed [P]!</b></font>"
			usr << sound('w1000b.mid')
			P.exp -= (P.exp / 2)
			P.loc = locate(54,9,3)  //Change this to where you want dead people to respawn
			usr.overlays += 'halo.dmi'
			usr.dead = 1
			usr.move = 1
			usr.icon_state = ""
			usr.sand = 0
			usr.inabattle = 0
			usr.clik = 0
			var/turf/battlearea/T = P.battlearea
			T.occupied = 0
			P.battlearea = null
			P.onbattlefield = null
			P.oldbattlefield = null
			P.HP = 1
			del (M)
		//Player is still alive, so go back to main combat menu
		else
			maincombat(P, M)