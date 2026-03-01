side = choose(-1, 1)

moveinterval = timerdefine(20, 16, struct_get(obj_game.AIs, "rancor"))
killinterval = timerdefine(10, 5, struct_get(obj_game.AIs, "rancor"))

movetimer = timerset(moveinterval, 45, 3) - 180
killtimer = killinterval

stage = 2
hits = 0
hitmax = 1
if (modifieractive(16)){
	hitmax = 4
}
image_xscale = side