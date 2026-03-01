progressmin = 0
progress = 0
progcap = timerdefine(50, 15, struct_get(obj_game.AIs, "blackened"))
clickpower = 360
if (modifieractive(38)){
	clickpower = 210
}
scorecooldown = 0