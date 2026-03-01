moveinterval = timerdefine(16, 6, struct_get(obj_game.AIs, "twoany"))
killinterval = timerdefine(8, 5.5, struct_get(obj_game.AIs, "twoany"))

movetimer = timerset(moveinterval, 20, 2)
killtimer = killinterval

stage = 0
shuttime = 0
shuttimemax = 1

if (modifieractive(6)){
	shuttimemax = 30
}