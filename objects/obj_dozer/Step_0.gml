if (modifieractive(39)){
	if (global.hitpause <= 0){
		image_angle = irandom_range(-5, 5)
		x = camera_get_view_x(view_camera[0]) + 640
		if (stage = 2){
			if (fxtime > 0){
				fxtime -= 1
			}else{
				fxtime = 6
				audio_play_sound(sfx_dozer, 1, false, 1, 0, 1)
			}
			if (killtimer > 0){
				killtimer -= 1
			}else{
				var _my = device_mouse_y_to_gui(0)
				if (_my > 720){
					if (obj_office.stillness > 0){
						stage = 0
						killtimer = killinterval
					}else{
						killscreen("Dozer", "Swallow your pride.", "dozer", spr_death_melt, death_melt)
					}
				}else{
					killscreen("Dozer", "Swallow your pride.", "dozer", spr_death_melt, death_melt)
				}
			}
		}else if (stage = 1){
			if (fxtime > 0){
				fxtime -= 1
			}else{
				fxtime = 6
				audio_play_sound(sfx_dozer, 1, false, 1, 0, 1.1)
			}
			if (warntimer > 0){
				warntimer -= 1
			}else{
				warntimer = warninterval
				stage += 1
				wake = false
				image_index = 0
				sprite_index = spr_dozer_awake
				if (modifieractive(21) && !modifieractive(22)){
					if (obj_conceit.stage != 0){
						obj_conceit.stage = 3
						obj_conceit.warntimer = obj_conceit.warninterval
						obj_conceit.killtimer = obj_conceit.killinterval
						obj_conceit.image_index = 0
						obj_conceit.sprite_index = spr_conceit_danger
					}
				}
			}
		}else{
			if (movetimer > 0){
				movetimer -= global.gamespeed
			}else{
				movetimer = timerset(moveinterval, 180, 2)
				stage += 1
			
			}
		}
	}
}