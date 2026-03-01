moveinterval = timerdefine(14, 9, struct_get(obj_game.AIs, "whim"))
killinterval = timerdefine(16, 10.5, struct_get(obj_game.AIs, "whim"))

if (modifieractive(1)){
	killinterval -= 110
}

movetimer = timerset(moveinterval, 30, 1.5) - 180
killtimer = killinterval

transanim = noone

stage = 3
image_alpha = 0
image_speed = 1