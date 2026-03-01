if (global.camflipped){
	if (collision_point(mouse_x, mouse_y, self, false, false)||mouse_check_button_pressed(mb_right)){
		if (mouse_check_button_pressed(mb_left)||mouse_check_button_pressed(mb_right)){
			if (!shocking){
				shocking = true
				instance_create_layer(x, y, "skillcheck", obj_camera_shock_skillcheck)
			}
		}
	}
	if (shocking){
		if (instance_exists(obj_camera_shock_skillcheck)){
			if (mouse_check_button_pressed(mb_left)||mouse_check_button_pressed(mb_right)){
				if (obj_camera_shock_skillcheck.delay < 1){
					if (place_meeting(x, y, obj_camera_shock_skillcheck)){
						camshock(global.cam)
					}
					instance_destroy(obj_camera_shock_skillcheck)
					shocking = false
				}
			}
		}
	}
}

if (shocking){
	sprite_index = spr_cam_skillcheck
}else{
	sprite_index = spr_cam_shock
}