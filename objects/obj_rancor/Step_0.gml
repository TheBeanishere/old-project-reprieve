if (modifieractive(15)){
	if (global.hitpause > 0){
	}else{
		if (stage = 4){
			image_xscale = side
			if (killtimer > 0){
				killtimer -= 1
			}else{
				killscreen("RANCOR", "They can attack on either side.", "rancor", spr_death_melt, death_melt)
			}
		}else{
			if (movetimer > 0){
				movetimer -= 1
			}else{
				movetimer = timerset(moveinterval, 45, 3)
				stage += 1
				if (side){
					makecamstatic(7, 7)
					if (stage = 4){
						if (modifieractive(17)){
							obj_rancor_clone.stage = 4
							obj_rancor_clone.side = -side
							audio_play_sound(sfx_rancor_right, 1, false, 0.9)
						}
						audio_play_sound(sfx_rancor_left, 1, false, 0.9)
					}
				}else{
					makecamstatic(6, 6)
					if (stage = 4){
						if (modifieractive(17)){
							obj_rancor_clone.stage = 4
							obj_rancor_clone.side = -side
							audio_play_sound(sfx_rancor_left, 1, false, 0.9)
						}
						audio_play_sound(sfx_rancor_right, 1, false, 0.9)
					}
				}
			}
		}
	}
}