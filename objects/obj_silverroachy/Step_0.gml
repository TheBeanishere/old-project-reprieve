if (modifieractive(42)){
	if (global.hitpause <= 0){
		progress += 0.35 + ((global.gamespeed-1/3) * 0.5)
		if (modifieractive(43)){
			progress += 0.15
		}
		if (progress > progcap){
			locked = true
			if (modifieractive(44)){
				killscreen("SilverRoachy", "You took the lethal modifier, not me", "silverroachy", spr_death_headless, death_headless)
			}
		}
		if (locked){
			global.camflipped = false
		}
		image_speed = 1.7 * (progress/progcap)
	}
}