if (global.hitpause > 0){
}else{
	if (!global.camflipped){
		if (collision_point(mouse_x, mouse_y, self, false, false)){
			drawalpha = lerp(drawalpha, 1, 0.1)
			if (mouse_check_button_pressed(mb_left) && !obj_silverroachy.locked){
				global.camflipped = !global.camflipped
			}
		}else{
			drawalpha = lerp(drawalpha, 0, 0.1)
		}
	}else{
		drawalpha = lerp(drawalpha, 0, 0.1)
	}
}