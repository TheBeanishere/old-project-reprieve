moveinterval = timerdefine(40, 16, struct_get(obj_game.AIs, "qualm"))
killinterval = timerdefine(22, 7, struct_get(obj_game.AIs, "qualm"))

movetimer = timerset(moveinterval, 30, 4) - 180
killtimer = killinterval

invul = 0
postime = 40
active = false
hits = 0

xdes = 0
ydes = 0