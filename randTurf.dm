/***********************************************************************
*				Combat System Demo by Zagreus							*
*		Feel free to use in your world and modify as you need.			*
*			Send questions or comments to Agentdex@sega.net				*
*	Special thanks to: Tom, Deadron, Zilal, Spuzzum, Air Mapster		*
*				And everyone else who helped me on the forums			*
************************************************************************/



/*Heres where the special area is. As you can see, it sets usr.onbattielf when
entering, and clears it when exiting. If you want to use more than one battlearea,
you will have to put spaces between them.*/
area
	battlearea1
		Enter()
			spawn()usr.onbattlefield = "battlearea1"
			return 1
		Exit()
			usr.onbattlefield = null
			return 1
area
	nobattles
		Enter()
			spawn()usr.onbattlefield = "nobattles"
			return 1
		Exit()
			spawn()usr.onbattlefield = "nobattles"
			return 1
area
	battlearea2
		Enter()
			spawn()usr.onbattlefield = "battlearea2"
			return 1
		Exit()
			usr.onbattlefield = null
			return 1

area
	battlearea3
		Enter()
			spawn()usr.onbattlefield = "battlearea3"
			return 1
		Exit()
			usr.onbattlefield = null
			return 1
area
	battlearea4
		Enter()
			spawn()usr.onbattlefield = "battlearea4"
			return 1
		Exit()
			usr.onbattlefield = null
			return 1



//Fill the battle areas with invisible wall to prevent player from moving.
//DO NOT put on the actual battlearea (blue) turf though.
	invisiblewall
		density = 1


turf
	grass
		icon = 'grass.dmi'
	void
		icon = 'void.dmi'

	battlearea
		icon = 'battlearea.dmi'
		var/occupied
	battlearea2
		icon = 'battlearea.dmi'
		var/occupied
