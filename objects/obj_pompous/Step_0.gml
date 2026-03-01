if (modifieractive(11)){
	if (global.hitpause > 0){
	}else{
		if (stage = 5){
			if (killtimer <= 80){
				if (sprite_index = spr_pompous_office_idle){
					transanim = spr_pompous_office_windup
					image_index = 0
				}
			}
			if (collision_point(mouse_x, mouse_y, self, false, false) && !global.camflipped && obj_office.stillness > 0){
				if (stilltime > stillmax && sprite_index != spr_pompous_office_exit){
					transanim = spr_pompous_office_exit
					image_index = 0
					bonusadd("HUMBLING", struct_get(obj_game.colours, "pompous"), 750)
					gamespeedchange(killtimer, killinterval)
				}else{
					stilltime += global.gamespeed
				}
			}else{
				if (killtimer > 0){
					killtimer -= 1
				}else{
					killscreen("Pompous", "HOVER YOUR MOUSE O V E R them.", "pompous", spr_death_flatten, death_flatten)
				}
			}
		}else{
			if (movetimer > 0){
				movetimer -= global.gamespeed
			}else{
				movetimer = timerset(moveinterval, 30, 2.25)
				stage += 1
				if (stage = 1){
					makecamstatic(1, 1)
				}else if (stage = 2){
					makecamstatic(1, 2)
				}else if (stage = 3){
					makecamstatic(2, 5)
				}else if (stage = 4){
					makecamstatic(5, 7)
				}else if (stage = 5){
					makecamstatic(7, 7)
					audio_play_sound(sfx_pompous, 1, false)
					darkness()
					image_alpha = 1
					transanim = spr_pompous_office_enter
					image_index = 0
					if (modifieractive(12)){
						image_xscale = choose(-1, 1)
					}
				}
			}
		}
		if (transanim != noone){
			sprite_index= transanim
		}
	}
}