if (modifieractive(39)){
	if (stage > 0){
		if (stage = 1){
			draw_self()
			draw_sprite_ext(spr_dozer, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1)
			draw_sprite_ext(spr_dozer_eyes, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1)
		}
		if (stage = 2){
			if (wake){
				draw_self()
				draw_sprite_ext(spr_dozer, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1)
				draw_sprite_ext(spr_dozer_awake, 5, x, y, image_xscale, image_yscale, image_angle, c_white, 1)
			}else{
				draw_sprite_ext(spr_dozer_fx, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1)
				draw_sprite_ext(spr_dozer, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1)
				draw_self()
			}
		}
	}
}