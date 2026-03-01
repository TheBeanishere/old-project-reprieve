side = choose(-1, 1)

moveinterval = timerdefine(20, 16, struct_get(obj_game.AIs, "rancor"))
killinterval = timerdefine(10, 5, struct_get(obj_game.AIs, "rancor"))

movetimer = timerset(moveinterval, 45, 3) - 180
killtimer = killinterval

stage = 2

image_xscale = side