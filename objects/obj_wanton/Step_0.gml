if (modifieractive(8)){
	if (global.hitpause > 0){
	}else{
		if (stage = 5){
			if (killtimer <= parrywindow){
				if (sprite_index = spr_wanton_office_idle){
					transanim = spr_wanton_office_windup
					image_index = 0
				}
			}
			if (collision_point(mouse_x, mouse_y, self, false, false) && !global.camflipped){
				var _dy = window_mouse_get_delta_y()
				var _dx = window_mouse_get_delta_x()
				stilltime += abs((_dy/15))
				stilltime += abs((_dx/30))
				if (stilltime > stillmax && sprite_index != spr_wanton_office_hit){
					transanim = spr_wanton_office_hit
					image_index = 0
					bonusadd("SELF CONTROL", struct_get(obj_game.colours, "wanton"), 650)
					gamespeedchange(killtimer, killinterval)
				}
			}
			if (killtimer > 0){
				killtimer -= 1
			}else{
				killscreen("Wanton", "You gotta jork your shit dude", "wanton", spr_death_flatten, death_flatten)
			}
		}else{
			if (movetimer > 0){
				movetimer -= global.gamespeed
			}else{
				movetimer = timerset(moveinterval, 20, 2)
				stage += 1
				if (stage = 1){
					makecamstatic(1, 1)
				}else if (stage = 2){
					makecamstatic(1, 2)
				}else if (stage = 3){
					makecamstatic(2, 3)
				}else if (stage = 4){
					makecamstatic(3, 6)
				}else if (stage = 5){
					transanim = spr_wanton_office_enter
					image_index = 0
					makecamstatic(6, 6)
					audio_play_sound(sfx_wanton, 1, false, 2)
					darkness()
					image_alpha = 1
					if (modifieractive(10)){
						image_xscale = choose(-1, 1)
					}
				}
			}
		}
		if (transanim != noone){
			sprite_index = transanim
		}
	}
}