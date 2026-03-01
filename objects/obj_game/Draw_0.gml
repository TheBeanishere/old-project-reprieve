draw_reset()
if (room = boot){
	draw_reset()
	draw_sprite(spr_boot, boottype, 640, 360)
	if (bootblack > 0){
		draw_set_alpha(bootblack)
		draw_set_colour(c_black)
		draw_rectangle(0, 0, 1920, 1080, false)
	}
}

if (room = transition){
	draw_sprite_ext(spr_intermission, choose(0, 1), 0, 0, 1, 1, 0, c_white, 0.5)
	draw_set_halign(fa_center)
	draw_text(640, 120, "DO YOU WANT MORE?\n\npress enter to reprieve further.\n\npress escape to see your results.")
}

if (room = menu){
	draw_set_colour(#B9B9B9)
	draw_set_valign(fa_bottom)
	var _thething = ""
	_thething += "Enter to play."
	_thething += "\nAfter each night, you can decide to do another night!."
	_thething += "\nYou'll choose more modifiers, and must pick atleast one."
	var _tutorial = ""
	_tutorial += "\nRight click to parry.\nRight click in cams to use the shock button."
	_tutorial += "\nPress space to stand still"
	_tutorial += "\nClick the rock pile to get a rock, press Z to throw it."
	_tutorial += "\n"
	draw_text_ext(120, 980, _tutorial, 42, 840)
	draw_text_ext(980, 980, "The night is 3 minutes long, but the faster you deal with enemies, the faster they'll appear(KILLTIMERS UNAFFECTED) and the faster the night will go.(Up to 4x faster!!)", 42, 840)
	draw_set_valign(fa_top)
	draw_text(120, 120, _thething)
	draw_reset()
}

if (room = gameover){
	draw_sprite(global.deathsprite, sprite_get_number(global.deathsprite)-1, 640, 360)
	draw_set_alpha(0.7)
	draw_set_colour(c_black)
	draw_rectangle(0, 0, 1280, 720, false)
	draw_reset()
	draw_set_halign(fa_center)
	draw_set_colour(c_grey)
	draw_text_transformed(640, 360, global.deathadvice + "\n\n\nPress enter to restart.\n\nPress escape to end this run.", 0.7, 0.7, 0)
	draw_set_colour(global.deathcolour)
	draw_text(640, 135, "YOU DIED TO\n" + global.deathculprit)
	draw_reset()
}

if (room = modifierroom||room = startingmodifiers){
	draw_sprite_tiled(spr_redbg, 0, -scrolloffset, scrolloffset)
}