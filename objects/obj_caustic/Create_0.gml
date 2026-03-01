y = irandom_range(180, 540)
x = irandom_range(180, 1400)
stage = 0
sfxtime = 0

moveinterval = timerdefine(50, 22, struct_get(obj_game.AIs, "caustic"))
killinterval = timerdefine(20, 10, struct_get(obj_game.AIs, "caustic"))
warninterval = 180

movetimer = timerset(moveinterval, 45, 5)
killtimer = killinterval
warntimer = warninterval

if (modifieractive(32)){
	warninterval = 60
	warntimer = warninterval
}