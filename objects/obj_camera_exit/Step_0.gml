if (global.camflipped){
	if (collision_point(mouse_x, mouse_y, self, false, false)){
		if (mouse_check_button_pressed(mb_left)){
			global.camflipped = !global.camflipped
		}
	}
}