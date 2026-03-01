if (modifieractive(33)){
	if (stage = 2){
		if (killtimer > 0){
			killtimer -= 1
		}else{
			killscreen("Travis", "Don't forget to check both camera 6 AND 7", "travis", spr_death_headless, death_headless)
		}
	}else if (stage = 1){
		if (killtimer > 0){
			killtimer -= 1
		}else{
			killscreen("Travis", "Don't forget to check both camera 6 AND 7", "travis", spr_death_headless, death_headless)
		}
		if (obj_door.shut){
			stage += 1
			audio_play_sound(sfx_2any_bonk, 1, false, 1, 0, 1.15)
			killtimer = killinterval*3
			bonusadd("GET BENT, LOSER.", struct_get(obj_game.colours, "travis"), 550)
			if (modifieractive(35)){
				makecamstatic(5, 5)
				audio_play_sound(sfx_n, 1, false)
				darkness()
				obj_n.image_alpha = 1
				obj_n.stage = 4
			}
		}
	}else{
		if (movetimer > 0){
			movetimer -= global.gamespeed
		}else{
			stage += 1
			movetimer = timerset(moveinterval, 90, 3)
			killtimer = killinterval
			side = choose(-1, 1)
			audio_play_sound(sfx_travis, 1, false)
		}
	}
}