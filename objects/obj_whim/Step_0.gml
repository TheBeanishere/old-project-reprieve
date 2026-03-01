if (modifieractive(0)){
	if (global.hitpause > 0){
	}else{
		if (stage = 6 && sprite_index != spr_whim_office_hit){
			if (killtimer > 0){
				killtimer -= 1
			}else{
				killscreen("Whim", "Don't forget to shock them!!", "whim", spr_death_corrode, death_corrode)
			}
			image_alpha = lerp(image_alpha, 0, 0.05)
		}else if (stage = 5){
			if (killtimer < 240){
				if (sprite_index = spr_whim_office_idle){
					transanim = spr_whim_office_windup
					image_index = 0
				}
			}
			if (killtimer > 0){
				if ((sprite_index = spr_whim_office_idle || sprite_index = spr_whim_office_aggro)){	
					killtimer -= 1
				}
			}else{
				killscreen("Whim", "Listen for their growl when they attack", "whim", spr_death_corrode, death_corrode)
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
					makecamstatic(1, 2)
				}else if (stage = 3){
					makecamstatic(2, 4)
				}else if (stage = 4){
					makecamstatic(4, 5)
				}else if (stage = 5){
					if (modifieractive(41)){
						obj_dozer.stage = 1
						obj_dozer.warntimer = obj_dozer.warninterval
					}
					makecamstatic(5, 5)
					image_index = 0
					transanim = spr_whim_office_enter
					audio_play_sound(sfx_whim, 1, false)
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