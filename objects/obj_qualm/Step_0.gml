if (modifieractive(24)){
	if (global.hitpause > 0){
	}else{
		if (active){
			if (invul > 0){
				invul -= 1
			}
			if (modifieractive(26)){
				global.gamespeed -= 0.0005 * (hits+1)
			}
			if (modifieractive(25)){
				if (postime > 0){
					postime -= 1
				}else{
					postime = 40
					xdes = irandom_range(180, 1400)
					ydes = irandom_range(180, 540)
				}
			}
			x = lerp(x, xdes, 0.1)
			y = lerp(y, ydes, 0.1)
			if (sprite_index != spr_qualm_death){
				audio_sound_pitch(sfx_qualm, 1 + (0.05 * hits))
				if (killtimer > 0){
					killtimer -= 1
				}else{
					killscreen("Qualm", "Don't forget to hit them 3 times.", "qualm", spr_death_analog, death_analog)
				}
			}else{
				audio_sound_pitch(sfx_qualm, audio_sound_get_pitch(sfx_qualm) + 0.01)
			}
		}else{
			if (movetimer > 0){
				movetimer -= 1
			}else{
				movetimer = timerset(moveinterval, 30, 4)
				active = true
				hits = 0
				invul = 0
				xdes = irandom_range(180, 1400)
				ydes = irandom_range(180, 540)
				audio_play_sound(sfx_qualm, 1, true, 1.4)
				audio_sound_pitch(sfx_qualm, 1)
			}
		}
	}
}