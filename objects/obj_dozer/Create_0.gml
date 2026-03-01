moveinterval = timerdefine(75, 25, struct_get(obj_game.AIs, "dozer"))
warninterval = timerdefine(4, 1.5, struct_get(obj_game.AIs, "dozer"))
if (modifieractive(40)){
	warninterval = timerdefine(4, 3.25, struct_get(obj_game.AIs, "dozer"))
}
killinterval = timerdefine(1, 0.3, struct_get(obj_game.AIs, "dozer"))

movetimer = timerset(moveinterval, 180, 2)
killtimer = killinterval
warntimer = warninterval

fxtime = 0
stage = 0
wake = false