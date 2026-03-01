moveinterval = timerdefine(60, 20, struct_get(obj_game.AIs, "stitchwork"))*2
killinterval = timerdefine(30, 12, struct_get(obj_game.AIs, "stitchwork"))*1.35

movetimer = timerset(moveinterval, 60, 3)
killtimer = killinterval

shocks = 0
shockmax = 1
if (modifieractive(20)){
	shockmax += 1
}

active = false
camdes = irandom_range(1, 7)