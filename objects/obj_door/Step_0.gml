if (!global.camflipped){
	var _overlap = false
	if (collision_point(mouse_x, mouse_y, obj_travisplush, false, true)){
		_overlap = true
	}
	if (collision_point(mouse_x, mouse_y, self, false, false) && !_overlap){
		if (mouse_check_button(mb_left)){
			shut = true
			dooropen = false
		}else{
			shut = false
			doorbang = false
		}
	}else{
		shut = false
		doorbang = false
	}
}else{
	shut = false
	doorbang = false
}

if (shut){
	if (image_index < 5){
		image_index = lerp(image_index, 6, 0.15)
	}
	if (floor(image_index) = 5 && !doorbang){
		doorbang = true
		audio_play_sound(sfx_doorshut, 1, false, 0.55, 0, 1.1)
	}
}else{
	if (image_index > 0){
		image_index = lerp(image_index, 0, 0.15)
	}
	if (floor(image_index) = 0 && !dooropen){
		dooropen = true
		audio_play_sound(sfx_doorshut, 1, false, 0.55, 0, 1)
	}
}