moveinterval = timerdefine(16, 7, struct_get(obj_game.AIs, "pompous"))
killinterval = timerdefine(14, 7, struct_get(obj_game.AIs, "pompous"))
stillmax = timerdefine(0.5, -3, struct_get(obj_game.AIs, "pompous"))

stilltime = 0
movetimer = timerset(moveinterval, 30, 2.25) - 180
killtimer = killinterval

stage = 0
if (modifieractive(12)){
	image_xscale = choose(-1, 1)
}
image_alpha = 0

transanim = noone