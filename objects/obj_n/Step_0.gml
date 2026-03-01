if (modifieractive(3)){
	if (global.hitpause > 0){
	}else{
		if (stage = 4){
			if (killtimer <= 70){
				if (sprite_index = spr_n_office_idle){
					transanim = spr_n_office_windup
					image_index = 0
				}
			}
			if (killtimer > 0){
				if (rocks < rockmax){	
					killtimer -= 1
				}
			}else{
				killscreen("N", "Make sure to always have a rock at the ready.", "n", spr_death_headless, death_headless)
			}
		}else{
			image_alpha = 0
			if (movetimer > 0){
				movetimer -= global.gamespeed
			}else{
				movetimer = timerset(moveinterval, 30, 1.5)
				stage += 1
				if (stage = 1){
					makecamstatic(1, 1)
				}else if (stage = 2){
					makecamstatic(1, 3)
				}else if (stage = 3){
					makecamstatic(3, 5)
				}else if (stage = 4){
					image_index = 0
					transanim = spr_n_office_enter
					makecamstatic(5, 5)
					audio_play_sound(sfx_n, 1, false)
					darkness()
					image_alpha = 1
				}
			}
		}
		if (transanim != noone){
			sprite_index = transanim
		}
	}
}