if (modifieractive(36)){
	if (collision_point(mouse_x, mouse_y, self, false, false)){
		draw_self()
		draw_sprite_ext(spr_blackened, image_index, x, y, 1, 1, 0, image_blend, progress/progcap)
	}else{
		draw_self()
		draw_sprite_ext(spr_blackened_white, image_index, x, y, 1, 1, 0, image_blend, progress/progcap)
	}
	var _a = progcap/2
	if (progress > progcap-_a){
		var _p = progress-(progcap-_a)
		var _prog = (_p/_a)
		var _frame = 23 * _prog
		draw_sprite(spr_blackened_eye, _frame-1, x, y)
	}else{
		draw_sprite(spr_blackened_eye, 0, x, y)
	}
}