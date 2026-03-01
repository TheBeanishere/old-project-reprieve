if (transanim != noone){
	if (transanim = spr_pompous_office_exit){
		stilltime = 0
		stage = 1
		killtimer = killinterval
	}
	if (transanim = spr_pompous_office_windup){
		sprite_index = spr_pompous_office_aggro
	}
	if (transanim = spr_pompous_office_enter){
		sprite_index = spr_pompous_office_idle
	}
	transanim = noone
}