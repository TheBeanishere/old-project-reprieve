moveinterval = timerdefine(40, 13, struct_get(obj_game.AIs, "creep"))*2

movetimer = timerset(moveinterval, 45, 4)

stage = 1

speedboost = 0