if (global.hitpause > 0){
}else{
	if (!global.camflipped && obj_office.stillness = 0){
		if (collision_point(mouse_x, mouse_y, self, false, false)){
			if (mouse_check_button_pressed(mb_left)){
				if (!global.rock){
					audio_play_sound(sfx_rockget, 1, false)
				}
				global.rock = true
			}
			image_index = 1
		}else{
			image_index = 0
		}
	}else{
		image_index = 0
	}
}