if (global.camflipped){
	if (collision_point(mouse_x, mouse_y, self, false, false)){
		image_alpha = lerp(image_alpha, basealpha + 0.45, 0.15)
		if (mouse_check_button_pressed(mb_left)){
			global.cam = camID
		}
	}else{
		image_alpha = lerp(image_alpha, basealpha, 0.15)
	}
}
if (global.cam = camID){
	selected = true
}else{
	selected = false
}

if (selected){
	basealpha = 0.3
}else{
	basealpha = 0
}

if (camID = obj_stitchwork.camdes && obj_stitchwork.active){
	basealpha += 0.3
	image_blend = struct_get(obj_game.colours, "stitchwork")
}if ((camID = 7 && obj_travis.side = -1)||(camID = 6 && obj_travis.side = 1) && obj_travis.stage = 2){
	basealpha += 0.3
	image_blend = struct_get(obj_game.colours, "travis")
}else{
	image_blend = c_white
}