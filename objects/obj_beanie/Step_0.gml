if (modifieractive(45)){
	if (active){
		image_alpha = 1
	}else{
		if (movetimer > 0){
			movetimer -= 1
		}else{
			audio_play_sound(sfx_beanie_aggro, 1, true, 3)
			active = true
		}
	}
}