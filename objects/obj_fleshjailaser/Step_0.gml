if (!instance_exists(obj_fleshjail)){
	instance_destroy(self)
}else{
	if (global.hitpause > 0){
		image_speed = 0
	}else{
		image_speed = 1
		if (!active){
			if (warntime > 0){
				if (warntime mod 10 = 0){
					audio_play_sound(sfx_fleshjail_laser_warn, 1, false, 1, 0, 1 + (0.4 - (0.4 * (warntime/warnings[obj_fleshjail.phase-1]))))
				}
				warntime -= 1
			}else{
				active = true
				audio_play_sound(sfx_fleshjail_laser, 1, false)
				sprite_index = spr_fleshjail_laser
				image_index = 0
			}
		}else{
			if (floor(image_index) >= 2 && floor(image_index) <= 4){
				parryable = true
				image_blend = c_red
			}else{
				image_blend = c_white
				parryable = false
			}
			if (!hit){
				if (floor(image_index) = 5){
					hit = true
					if (collision_point(mouse_x, mouse_y, self, false, false)){
						playerdamageboss(15)
						global.hitpause = 30
						obj_game.shake = 45
					}
				}
			}
		
		}
	}
}