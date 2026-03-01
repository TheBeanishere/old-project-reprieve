if (modifieractive(13)){
	if (modifieractive(14)){
		if (global.camflipped && global.cam = 7){
			speedboost = 0
		}else{
			speedboost += 0.05
		}
	}
	if (movetimer > 0){
		movetimer -= global.gamespeed/2
		movetimer -= speedboost/100
	}else{
		movetimer = timerset(moveinterval, 45, 4)
		stage += 1
		makecamstatic(7, 7)
		var _p = random_range(0.9, 1.1)
		audio_play_sound(sfx_creep, 1, false, 1, 0, _p)
		if (stage = 5){
			killscreen("creep", "The stalker. It creeps. Don't forget.", "creep", spr_death_headless, death_headless)
		}
	}
}