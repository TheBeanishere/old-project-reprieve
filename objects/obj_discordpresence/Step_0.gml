if (updatetimer > 0){
	updatetimer -= 1
}else{
	if (room = game){
		var _speedrank = ""
		var _speedname = ""
		if (obj_hud.speedscore > 110000-1){
			_speedrank = "rank_z"
			_speedname = "A ZANY RANK"
		}else if (obj_hud.speedscore > 85000-1){
			_speedrank = "rank_mml"
			_speedname = "A MAXIUM MANMADE LETHALITY RANK"
		}else if (obj_hud.speedscore > 57500-1){
			_speedrank = "rank_sss"
			_speedname = "A STUPID STUNNING STYLE RANK"
		}else if (obj_hud.speedscore > 33500-1){
			_speedrank = "rank_ss"
			_speedname = "A STYLISHLY SILLY RANK"
		}else if (obj_hud.speedscore > 23000-1){
			_speedrank = "rank_s"
			_speedname = "A SUPREME RANK"
		}else if (obj_hud.speedscore > 12500-1){
			_speedrank = "rank_a"
			_speedname = "AN ABSURD RANK"
		}else if (obj_hud.speedscore > 7000-1){
			_speedrank = "rank_b"
			_speedname = "A BRILLIANT RANK"
		}else if (obj_hud.speedscore > 2500-1){
			_speedrank = "rank_c"
			_speedname = "A RANK THAT COULD BE WORSE"
		}else if (obj_hud.speedscore > 0){
			_speedrank = "rank_d"
			_speedname = "A RANK TO DO BETTER AT"
		}else{
			_speedrank = "rank_f"
			_speedname = "A FAILING RANK"
		}
		np_setpresence("REPRIEVING WITH " + _speedname, "", "icon", _speedrank)
	}else if (room = gameover){
		np_setpresence("DEAD BECAUSE OF " + global.deathculprit, "", "icon", "")
	}else if (room = modifierroom||startingmodifiers||currentmodifiers){
		np_setpresence("CHOOSING MODIFIERS", "", "icon", "")
	}else if (room = transition){
		np_setpresence("...?", "", "icon", "")
	}else{
		np_setpresence("IN THE MENUS", "", "icon", "")
	}
	
	np_update()
	updatetimer = 180
}