if (collision_point(mouse_x, mouse_y, self, false, false)){
	image_xscale = lerp(image_xscale, 1.1, 0.1)
	image_yscale = lerp(image_yscale, 1.1, 0.1)
	if (mouse_check_button_pressed(mb_left)){
		if (mymodifier = 46){
			with(obj_game){
				global.gamespeed = 1
				global.laps = 1
				global.scores = []
				global.scoregain = 0
				scr_resetmodifiers()
			}
			global.zanyhp = 100
			global.beaniebossphase = 1
			global.beanieboss = true
			room_goto(beanieprime)
		}
		if (!chose){
			modifierenable(mymodifier)
			chose = true
			image_xscale = 1.25
			image_yscale = 0.75
			obj_game.modifierschose += 1
			flash = 1
			audio_play_sound(sfx_modifieradd, 1, false, 1, 0, random_range(0.85, 1.15))
			image_angle = irandom_range(0, 359)
		}
	}
}else{
	image_xscale = lerp(image_xscale, 1, 0.1)
	image_yscale = lerp(image_yscale, 1, 0.1)
}

if (chose){
	image_angle += 24 - (24 *(image_alpha/1))
	if (flash > 0){
		flash -= 0.035
	}else if (image_alpha > 0){
		image_alpha -= 0.01
	}else{
		instance_destroy(self)
	}
}else{
	if (image_angle > 0){
		image_angle -= 24 * (image_xscale/1)
	}
	if (image_angle < 0){
		image_angle = lerp(image_angle, 0, 0.2)
	}
}