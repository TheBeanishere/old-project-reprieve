moveinterval = timerdefine(65, 20, 1)*2
killinterval = timerdefine(10, 0, 1)

if (modifieractive(34)){
	moveinterval = timerdefine(65, 30, 1)
}

movetimer = timerset(moveinterval, 90, 3)
killtimer = killinterval
stage = 0
side = choose(-1, 1)