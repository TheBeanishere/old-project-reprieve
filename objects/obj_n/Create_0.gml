moveinterval = timerdefine(17, 10, struct_get(obj_game.AIs, "n"))
killinterval = timerdefine(17, 10, struct_get(obj_game.AIs, "n"))

movetimer = timerset(moveinterval, 30, 1.5) - 180
killtimer = killinterval

rocks = 0
rockmax = 1
if (modifieractive(4)){
	rockmax += 1
}

stage = 0
image_alpha = 0

transanim = noone