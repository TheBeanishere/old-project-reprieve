if (global.hitpause > 0){
	if (collision_point(mouse_x, mouse_y, self, false, false) && mouse_check_button_pressed(mb_left)){
		instance_destroy(self)
		global.rock = true
		bonusadd("ROCK RE-GET", #777777, 75)
	}
}else{
	spdY += 0.98
	y += spdY

	if (collision_point(mouse_x, mouse_y, self, false, false) && mouse_check_button_pressed(mb_left)){
		instance_destroy(self)
		global.rock = true
		bonusadd("ROCK RE-GET", #777777, 75)
	}

	image_angle += anglechange

	if (y > room_height){
		if (image_alpha > 0){
			image_alpha -= 0.075
		}else{
			instance_destroy(self)
		}
	}
}