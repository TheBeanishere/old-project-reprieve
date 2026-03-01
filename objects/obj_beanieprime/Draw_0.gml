draw_self()
if (phase > 0){
	if (state = "attack" || state = "combo"){
		if (sprite_index = spr_beaniePRIME_blast){
			draw_set_colour(#f2ce18)
			draw_set_alpha(0.55)
			draw_rectangle(0, 0, 1580, 720, false)
			draw_reset()
		}else{
			if (floor(image_index) < hurtframe){
				draw_set_colour(#f2ce18)
				draw_set_alpha(0.55)
				draw_rectangle(damagetar - 200, 0, damagetar + 200, 720, false)
				draw_reset()
			}
		}
	}
}
if (phase = 0){
	if (introphase = 2){
		if (sprite_index = spr_beaniePRIME_chop_2 && global.hitpause > 0){
			draw_sprite(spr_office_desk_break, 0, 800, 360)
		}
	}
}
if (killflesh > 0){
	draw_sprite_ext(spr_fleshjail, choose(0, 1), irandom_range(780, 820), irandom_range(340, 380), 1, 1, 0, c_white, 1)
}
if (state = "winded"){
	draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, c_blue, 0.7)
}