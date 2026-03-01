if (modifieractive(36)){
	if (global.hitpause <= 0){
		if (progress > progcap-1){
			killscreen("Blackened", "Don't forget to send them back, you'll recieve points for fully regressing them", "blackened", spr_death_corrode, death_corrode)
		}
		if (progress >= progcap-45){
			image_blend = c_red
			x = 790 + irandom_range(-10, 10)
		}else{
			image_blend = c_white
			x = 790
		}
		if (modifieractive(36)){
			if (progress > (progcap/2)){
				progressmin = (progcap/2)
			}
		}
		progress += 0.35 + ((global.gamespeed-1/3)*0.35)
		progress = clamp(progress, progressmin, progcap)
		if (collision_point(mouse_x, mouse_y, self, false, false)){
			sprite_index = spr_blackened_white
			if (mouse_check_button_pressed(mb_left)){
				if (progress-clickpower < progressmin && scorecooldown <= 0){
					bonusadd("KINDNESS", struct_get(obj_game.colours, "blackened"), 800)
					scorecooldown = 210
					audio_play_sound(sfx_blackened, 1, false)
				}
				progress -= clickpower
			}
		}else{
			sprite_index = spr_blackened
		}
		scorecooldown -= 1
	}
}