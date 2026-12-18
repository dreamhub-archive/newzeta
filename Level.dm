/***********************************************************************
*				Combat System Demo by Zagreus							*
*		Feel free to use in your world and modify as you need.			*
*			Send questions or comments to Agentdex@sega.net				*
*	Special thanks to: Tom, Deadron, Zilal, Spuzzum, Air Mapster		*
*				And everyone else who helped me on the forums			*
************************************************************************/

//Just a very basic level system to make the combat actualy do something.
mob
	proc
		checklevel(mob/M as mob)
			if (M.exp >= M.expreq)
				levelup(M)


		levelup(mob/M as mob)
			M << "You gain a level! You are now level [M.level + 1]!"
			if (usr.hit <= 100)
				usr.hit += rand(5,10)
			M.attack += rand(1, 5)
			M.defense += rand(1,3)
			M.agility += rand(1, 3)
			M.evade += rand(1, 3)
			M.MAXHP += 10 + rand (5,10)
			M.level += 1
			M.exp = 0
			usr.expreq += 150
			usr.HP = usr.MAXHP
