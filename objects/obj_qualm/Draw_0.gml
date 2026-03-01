if (modifieractive(24)){
	if (active){
		draw_self()
		if (sprite_index != spr_qualm_death){
			draw_sprite_ext(spr_qualm_eyes, hits, x, y, 1, 1, image_angle, c_white, 1)
		}
	}
}