if (modifieractive(27)){
	if (!audio_is_playing(sfx_reap)){
		audio_play_sound(sfx_reap, 1, true, 4, 0, 1)
	}
	if (global.hitpause > 0){
		image_blend = c_white
		if (stuntime > 0){
			image_angle += 7
		}else{
			speed = 0
			touchtime = 0
		}
	}else{
		var _g = audio_sound_get_gain(sfx_reap)
		var _p = audio_sound_get_pitch(sfx_reap)
		if (stuntime > 0){
			audio_sound_gain(sfx_reap, lerp(_g, 0, 0.05), 0)
			audio_sound_pitch(sfx_reap, lerp(_p, 0.8, 0.15))
			image_blend = c_white
			speed = 0
			stuntime -= global.gamespeed
			touchtime = 0
			image_alpha = 0
		}else{
			image_alpha = 0.7
			var _dis = distance_to_point(mouse_x, mouse_y)
			_dis = clamp(_dis, 0, 300)
			image_index = 16 - (16 * (_dis/300))
			var _twitchreduce = (8 * (_dis/300)) + (8 * (touchtime/40))
			image_angle = irandom_range(-(16 - _twitchreduce), 16 - _twitchreduce)
			var _dirgo = point_direction(x, y, mouse_x, mouse_y)
			var _diff = angle_difference(_dirgo, direction)
			_diff = clamp(_diff, -turnspeed, turnspeed)
			direction += (_diff)
			
			var _disclamp = clamp(_dis, 0, 200)
			var _mgain = 1.5
			
			if (_dis > 200){
				audio_sound_gain(sfx_reap,  0, 0)
			}else{
				audio_sound_gain(sfx_reap, (1.5*((200 - _disclamp)/200)) + (_mgain * (touchtime/40)), 0)
			}
			audio_sound_pitch(sfx_reap, 1 + (0.6 * (touchtime/40)))

			var _speedreduce = _dis/150
			var _sh = (basespeed/4)*3

			if (modifieractive(28)){
				speed = 0
				if (tptime > 0){
					tptime -= 1
					if (global.camflipped){
						tptime += 0.5
					}
				}else{
					tptime = 50
					x = mouse_x
					y = mouse_y
				}
			}else{
				if (global.camflipped){
					speed = (basespeed - (_sh - (_speedreduce * _sh))) - 3
				}else{
					speed = (basespeed - (_sh - (_speedreduce * _sh)))
				}
			}

			if (collision_point(mouse_x, mouse_y, self, false, false)){
				touchtime += 1
				if (touchtime > 10){
					image_blend = c_red
				}else{
					image_blend = c_white
				}
				global.gamespeed -= 0.005
				if (touchtime > 40){
					killscreen("Reap", "Keep moving.", "reap", spr_death_analog, death_analog)
				}
			}else{
				touchtime = 0
				image_blend = c_white
			}
			if (fxtime > 0){
				fxtime -= 1
			}else{
				fxtime = irandom_range(9, 13)
				instance_create_layer(x, y, "speed", obj_reapfx)
			}
		}
	}
}