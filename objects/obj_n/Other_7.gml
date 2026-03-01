if (transanim != noone){
	if (transanim = spr_n_office_exit){
		stage = 1
		image_alpha = 1
		rocks = 0
		killtimer = killinterval
	}
	if (transanim = spr_n_office_windup){
		sprite_index = spr_n_office_aggro
	}
	if (transanim = spr_n_office_enter){
		sprite_index = spr_n_office_idle
	}
	transanim = noone
}
if (sprite_index = spr_n_office_hit){
	if (rocks >= rockmax){	
		transanim = spr_n_office_exit
		image_index = 0
	}else{
		sprite_index = spr_n_office_idle
	}
}