if (transanim != noone){
	if (transanim = spr_whim_office_windup){
		sprite_index = spr_whim_office_aggro
	}
	if (transanim = spr_whim_office_enter){
		sprite_index = spr_whim_office_idle
	}
	if (transanim = spr_whim_office_hit){
		killtimer = killinterval
		if (modifieractive(2)){
			stage += 1
			killtimer = killinterval*4
		}else{
			stage = 1
		}
	}
	transanim = noone
}