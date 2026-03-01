if (modifieractive(21)){
	if (global.hitpause > 0){
	}else{
		x = camera_get_view_x(view_camera[0]) + xoffset
		image_angle = 0 + irandom_range(-3, 3)
		if (stage > 0){
			image_alpha = 1
			if (stage = 1){
				sprite_index = spr_conceit_safe
				if (warntimer > 0){
					warntimer -= 1
				}else{
					warntimer = warninterval
					stage += 1
				}
			}else if (stage = 2){
				sprite_index = spr_conceit_warn
				if (sfxtime > 0){
					sfxtime -= 1
				}else{
					sfxtime += 1
					audio_stop_sound(sfx_conceit_warn)
					audio_play_sound(sfx_conceit_warn, 1, false, 0.7)
				}
				if (killtimer > 0){
					killtimer -= 1
				}else{
					stage += 1
					killtimer = killinterval
					audio_stop_sound(sfx_conceit_warn)
					audio_play_sound(sfx_conceit_attack, 1, false)
					sprite_index = spr_conceit_danger
					image_index = 0
					if (modifieractive(39) && !modifieractive(22)){
						if (obj_dozer.stage = 1){
							obj_dozer.stage = 2
							obj_dozer.warntimer = obj_dozer.warninterval
							obj_dozer.wake = false
							obj_dozer.image_index = 0
							obj_dozer.sprite_index = spr_dozer_awake
						}
					}
					if (modifieractive(23)){
						if (obj_office.stillness > 0){
							deathtimer = deathinterval
							audio_play_sound(sfx_conceit_warn, 1, false, 1, 0, 1.15)
							stage = 0
							if (modifieractive(22)){	
								bonusadd("Financial compenstion", struct_get(obj_game.colours, "conceit"), 650)
							}
						}
					}
				}

			}else if (stage = 3){
				if (obj_conceit.deathtimer <= 20){
					image_blend = #ff9999
				}else{
					image_blend = c_white
				}
				if (!modifieractive(23)){
					if (obj_office.stillness > 0){
						deathtimer = deathinterval
						audio_play_sound(sfx_conceit_warn, 1, false, 1, 0, 1.15)
						stage = 0
						if (modifieractive(22)){	
							bonusadd("Financial compenstion", struct_get(obj_game.colours, "conceit"), 650)
						}
					}
				}
				if (deathtimer > 0){
					deathtimer -= 1
					if (global.camflipped){
						deathtimer += 0.5
					}
				}else{
					killscreen("Conceit", "React quicker next time!!", "conceit", spr_death_smile, death_smile)
				}
			}
		}else{
			image_alpha = 0
			if (movetimer > 0){
				movetimer -= global.gamespeed
			}else{
				stage += 1
				image_blend = c_white
				image_speed = 1
				movetimer = timerset(moveinterval, 300, 1.5)
			}
		}
	}
}