if (modifieractive(7)){
	if (global.hitpause > 0){
	}else{
		if (stage = 4){
			if (obj_wanton.stage < 5){
				if (obj_door.shut){
					if (shuttime >= shuttimemax-1){
						audio_play_sound(sfx_2any_bonk, 1, false, 0.65, 0, 0.9)
						shuttime = 0
						gamespeedchange(killtimer, killinterval)
						killtimer = killinterval
						stage = 0
						bonusadd("I hate you.", struct_get(obj_game.colours, "twoany"), 600)
					}else{
						shuttime += 1
					}
				}else{
					shuttime = 0
					if (killtimer > 0){
						killtimer -= 1
					}else{
						killscreen("2any", "Deal with her quickly, she has the shortest kill timer!!", "twoany", spr_death_gun, death_gun)
					}
				}
			}else{
				if (obj_door.shut){
					if (shuttime > 19){
						audio_play_sound(sfx_2any_bonk, 1, false, 0.65, 0, 0.9)
						shuttime = 0
						gamespeedchange(killtimer, killinterval)
						killtimer = killinterval
						stage = 0
					}else{
						shuttime += 1
					}
				}else{
					shuttime = 0
				}
			}
		}else{
			if (movetimer > 0){
				movetimer -= global.gamespeed
			}else{
				movetimer = timerset(moveinterval, 30, 1.5)
				stage += 1
				if (stage = 1){
					makecamstatic(2, 2)
				}else if (stage = 2){
					makecamstatic(2, 3)
				}else if (stage = 3){
					makecamstatic(3, 6)
				}else if (stage = 4){
					makecamstatic(6, 6)
					var _v = choose(sfx_2any_1, sfx_2any_2, sfx_2any_3, sfx_2any_4, sfx_2any_5)
					audio_play_sound(_v, 1, false, 4.5, 0, 0.9)
					darkness()
					image_alpha = 1
				}
			}
		}
	}
}