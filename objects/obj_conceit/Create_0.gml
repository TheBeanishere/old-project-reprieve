moveinterval = timerdefine(53, 18, struct_get(obj_game.AIs, "conceit"))
killinterval = timerdefine(2, 0.8, struct_get(obj_game.AIs, "conceit"))
warninterval = timerdefine(4, 2, struct_get(obj_game.AIs, "conceit"))
deathinterval = 30

movetimer = timerset(moveinterval, 300, 1.5) - 300
killtimer = killinterval
warntimer = warninterval
deathtimer = deathinterval

sfxtime = 6

xoffset = x - 150
stage = 0