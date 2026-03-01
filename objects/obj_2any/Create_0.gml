moveinterval = timerdefine(14, 6, struct_get(obj_game.AIs, "twoany"))
killinterval = timerdefine(8, 5.5, struct_get(obj_game.AIs, "twoany"))

movetimer = timerset(moveinterval, 30, 1.5)
killtimer = killinterval

stage = 2
shuttime = 0
shuttimemax = 1

if (modifieractive(5)){
	shuttimemax = 30
}