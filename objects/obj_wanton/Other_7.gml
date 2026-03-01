if (transanim != noone){
	if (transanim = spr_wanton_office_enter){
		sprite_index = spr_wanton_office_idle
	}
	if (transanim = spr_wanton_office_windup){
		sprite_index = spr_wanton_office_aggro
	}
	if (transanim = spr_wanton_office_hit){
		stage = 1
		killtimer = killinterval
		stilltime = 0
	}
	transanim = noone
}