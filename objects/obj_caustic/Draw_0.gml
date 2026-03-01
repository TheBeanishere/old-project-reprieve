if (modifieractive(30)){
	if (stage = 2){
		draw_self()
	}else if (stage = 1){
		if (sfxtime > 15){
			draw_sprite_ext(spr_caustic_warn, 0, x, y, 1, 1, 0, c_white, 1)
		}
	}
}