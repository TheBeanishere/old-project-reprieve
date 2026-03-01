if (modifieractive(18)){
	if (active){
		if (modifieractive(19)){
			if (image_alpha > 0){
				image_alpha -= 0.01
			}
		}
		var _pitch = 1 + (0.35 - (0.35*(killtimer/killinterval)))
		audio_sound_pitch(sfx_stitchwork, _pitch)
		if (killtimer > 0){
			killtimer -= 1
		}else{
			killscreen("Stitchwork", "Deal with it quickly.", "stitchwork", spr_death_half, death_half)
		}
	}else{
		if (movetimer > 0){
			movetimer -= global.gamespeed
		}else{
			image_alpha = 1
			movetimer = timerset(moveinterval, 60, 3)
			camdes = irandom_range(1, 6)
			active = true
			audio_play_sound(sfx_stitchwork, 1, true, 3, 0, 1)
		}
	}
}