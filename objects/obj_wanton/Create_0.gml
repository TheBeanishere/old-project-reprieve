moveinterval = timerdefine(18, 7.5, struct_get(obj_game.AIs, "wanton"))
killinterval = timerdefine(20, 9.5, struct_get(obj_game.AIs, "wanton"))
stillmax = timerdefine(1.5, -3.5, struct_get(obj_game.AIs, "wanton"))
parrywindow = 70

if (modifieractive(9)){
	stillmax = timerdefine(1.5, -5.5, struct_get(obj_game.AIs, "wanton"))
	killinterval += 150
}
if (modifieractive(10)){
	killinterval -= 250
	parrywindow = 135
	if (modifieractive(9)){
		parrywindow -= 20
	}
}

stilltime = 0
movetimer = timerset(moveinterval, 20, 1.5) - 180
killtimer = killinterval

stage = 3

transanim = noone