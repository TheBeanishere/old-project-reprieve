if (modifieractive(30)){
	if (global.hitpause > 0){
	}else{
		if (stage = 2){
			if (killtimer <= 40){
				image_blend = #ff9999
			}else{
				image_blend = c_white
			}
			if (killtimer > 0){
				killtimer -= 1
			}else{
				killscreen("Caustic", "Look for their attack position before they appear.", "caustic", spr_death_melt, death_melt)
			}
		}else if (stage = 1){
			if (warntimer > 0){
				warntimer -= 1
				if (sfxtime > 0){
					sfxtime -= 1
				}else{
					sfxtime = 30
					audio_play_sound(sfx_caustic_alert, 1, false)
					if (modifieractive(31)){
						y = irandom_range(180, 540)
						x = irandom_range(580, 1000)
					}
				}
			}else{
				stage += 1
				audio_stop_sound(sfx_caustic_alert)
				audio_play_sound(sfx_caustic_spawn, 1, false)
			}
		}else{
			if (movetimer > 0){
				movetimer -= global.gamespeed
			}else{
				stage += 1
				movetimer = timerset(moveinterval, 45, 5)
				killtimer = killinterval
				warntimer = warninterval
				y = irandom_range(180, 540)
				x = irandom_range(580, 1000)
			}
		}
	}
}