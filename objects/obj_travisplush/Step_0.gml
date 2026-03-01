if (global.hitpause > 0){
}else{
	if (explode){
		if (explodetimes > 4){
			if (explodetimer > 6){
				image_blend = c_red
			}else{
				image_blend = c_white
			}
		}else{
			if (explodetimer > 12){
				image_blend = c_red
			}else{
				image_blend = c_white
			}
		}
		if (explodetimer > 0){
			explodetimer -= 1
		}else{
			audio_stop_sound(sfx_beep)
			audio_play_sound(sfx_beep, 1, false, 1)
			explodetimes += 1
			if (explodetimes > 4){
				explodetimer = 12
			}else{
				explodetimer = 24
			}
		}
		if (explodetimes = 9){
			instance_create_layer(x, y, "boom", obj_boom)
			explodetimes += 1
		}
	}else{
		if (!global.camflipped){
			if (collision_point(mouse_x, mouse_y, self, false, false) && !instance_exists(obj_boom)){
				if (mouse_check_button_pressed(mb_left)){
					image_xscale = 1
					image_yscale = 0.65
					squeaks += 1
					squeaktime = 10
					audio_stop_sound(sfx_squeak)
					var _pitch = 1 + (squeaks * 0.0075)
					var _r = irandom_range(0, 8)
					if (_r = 0){
						audio_play_sound(sfx_squeak_1, 1, false, 0.65, 0, _pitch)
					}else{
						audio_play_sound(sfx_squeak, 1, false, 0.65, 0, _pitch)
					}
					if (squeaks > 30){
						explode = true
					}
				}
			}
		}

		if (squeaks > 0){
			if (squeaktime > 0){
				squeaktime -= 1
			}else{
				squeaks = 0
			}
		}
	}

	image_xscale = lerp(image_xscale, 0.75, 0.1)
	image_yscale = lerp(image_yscale, 0.75, 0.1)
}