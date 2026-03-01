if (room = game){
	if (obj_office.stillness > 0){
		draw_sprite_ext(spr_still, 0, 1920/2, 1080/2, 1.5, 1.5, 0, c_white, obj_office.stillness)
	}
}

if (room = beanieprimewin){
	draw_set_halign(fa_center)
	draw_set_valign(fa_middle)
	draw_set_colour(#f2ce18)
	draw_text(960, 540, "You killed me.\n\nAsshole. >:[")
	draw_set_colour(c_white)
	draw_text(960, 945, "Press enter to continue.")
	draw_reset()
}

if (room = finalrank){
	if (finalscoreprog < 1){
		var _tick = 0
		var _xoffset = 0
		var _yoffset = 0
		var _icon = 0
		draw_text(16, 5, "ACTIVE MODIFIERS")
		draw_text(134*5, 5, "ACTIVE UPGRADES")
		draw_text(134*5, 10, "________________")
		draw_sprite_ext(spr_modifiers, 53, 134*6, 150, 0.5, 0.5, 0, c_white, 1)
		draw_sprite_ext(spr_modifiers, 54, 134*6 + 192, 150, 0.5, 0.5, 0, c_white, 1)
		draw_sprite_ext(spr_modifiers, 55, 134*6, 150 + (192 * 0.7), 0.5, 0.5, 0, c_white, 1)
		draw_sprite_ext(spr_modifiers, 56, 134*6 + 192, 150 + (192 * 0.7), 0.5, 0.5, 0, c_white, 1)
		draw_sprite_ext(spr_modifiers, 57, 134*6, 150 + (192 * 1.4), 0.5, 0.5, 0, c_white, 1)
		draw_text(16, 10, "________________")
		repeat(array_length(modifiers)){
			if (struct_get(modifiers[_tick], "active") = true){
					_icon =  struct_get(modifiers[_tick], "icon")
				draw_sprite_ext(spr_modifiers, _icon, 90 + _xoffset, 134 + _yoffset, 0.35, 0.35, 0, c_white, 1)
				_xoffset += 134
				if (_xoffset > 134*4){
					_xoffset = 0
					_yoffset += 192/3
				}
			}
			_tick += 1
		}
		
		
		
		var _score = 0
		var _ticker = 0
		var _rank = ""
		var _colour = #ffffff
		var _totalscore = 0
		finalranking = 0
		repeat(array_length(global.animscores)){
			_score = global.animscores[_ticker]
			if (_score > 109999){
				_rank = "Z"
				_colour = #2c5fb0
			}else if (_score > 79999){
				_rank = "MML"
				_colour = #ff8f1e
			}else if (_score > 53999){
				_rank = "SSS"
				_colour = #ffe339
			}else if (_score > 27999){
				_rank = "SS"
				_colour = #ffe339
			}else if (_score > 19499){
				_rank = "S"
				_colour = #ffe339
			}else if (_score > 10499){
				_rank = "A"
				_colour = #95e91d
			}else if (_score > 6999){
				_rank = "B"
				_colour = #21bf6f
			}else if (_score > 2499){
				_rank = "C"
				_colour = #33caf3
			}else if (_score > 0){
				_rank = "D"
				_colour = #771d93
			}else{
				_rank = "F"
				_colour = #d00012
			}
			draw_set_halign(fa_right)
			draw_set_colour(c_white)
			draw_text(1070+(192*2), 32 + (60 * _ticker), "LAP " + string(_ticker+1) + ": " + _rank)
			draw_text(1070+(192*2), 28 + (60 * _ticker), "LAP " + string(_ticker+1) + ": " + _rank)
			draw_text(1068+(192*2), 30 + (60 * _ticker), "LAP " + string(_ticker+1) + ": " + _rank)
			draw_text(1072+(192*2), 30 + (60 * _ticker), "LAP " + string(_ticker+1) + ": " + _rank)
			draw_set_colour(_colour)
			draw_text(1070+(192*2), 30 + (60 * _ticker), "LAP " + string(_ticker+1) + ": " + _rank)
			draw_reset()
			draw_text(1080+(192*2), 30 + (60 * _ticker), string(_score) + " Points")
			_ticker += 1
			_totalscore += ceil(_score/(array_length(global.scores)))
		}
		if (array_length(global.animscores) = array_length(global.scores)){
			if (_score > 109999){
				finalranking = 9
				_colour = #2c5fb0
			}else if (_score > 79999){
				finalranking = 8
				_colour = #ff8f1e
			}else if (_score > 53999){
				finalranking = 7
				_colour = #ffe339
			}else if (_score > 27999){
				finalranking = 6
				_colour = #ffe339
			}else if (_score > 19499){
				finalranking = 5
				_colour = #ffe339
			}else if (_score > 10499){
				finalranking = 4
				_colour = #95e91d
			}else if (_score > 6999){
				finalranking = 3
				_colour = #21bf6f
			}else if (_score > 2499){
				finalranking = 2
				_colour = #33caf3
			}else if (_score > 0){
				finalranking = 1
				_colour = #771d93
			}else{
				finalranking = 0
				_colour = #d00012
			}
			draw_set_colour(c_white)
			draw_text(780+(192*2), 30 + (60 * (_ticker-1)) + 15, "__________________________")
			var _tt = string(_totalscore) + " Points" + "\n\nTOTAL MODIFIER \nSCORE BONUS OF\n" + string((global.scoregain)*100) + "%!!"
			draw_text(982+(192*2), 30 + (60 * _ticker), _tt)
			draw_text(978+(192*2), 30 + (60 * _ticker), _tt)
			draw_text(980+(192*2), 28 + (60 * _ticker), _tt)
			draw_text(980+(192*2), 32 + (60 * _ticker), _tt)
			draw_set_colour(_colour)
			draw_text(980+(192*2), 30 + (60 * _ticker), _tt)
			draw_reset()
		}
		draw_text(1080+192, 630*1.5, "Press Enter to continue.")
	}else{
		draw_sprite_ext(spr_finalranks, finalranking, 1920/2, 1080/2, 1.5, 1.5, 0, c_white, 1)
		draw_sprite_ext(spr_speedrank, finalranking, -700*1.5, 64, 1.5, 1.5, 0, c_white, 1)
		draw_set_alpha(finalscorefade)
		draw_set_colour(c_white)
		draw_rectangle(0, 0, 1920, 1080, false)
		draw_reset()
		draw_text(730*1.5, 630*1.5, "Press Enter to continue.")
	}
}

if (room = currentmodifiers){
	draw_set_valign(fa_bottom)
	draw_set_halign(fa_right)
	draw_text(1920, 1080, "ENTER TO PLAY" + "\n" + string(modifiercamxpos))
	draw_reset()
	var _t = 0
	var _xoffset = 0
	var _yoffset = 0
	var _icon = 0
	var _name = ""
	var _colour = #FFFFFF
	var _desc = ""
	var _modifiername = ""
	repeat(array_length(modifiers)){
		if (struct_get(modifiers[_t], "active") = true){
			_icon = struct_get(modifiers[_t], "icon")
			_modifiername = struct_get(modifiers[_t], "name")
			ini_open("lang.txt")
			_name = ini_read_string("modifiers", _modifiername, "FUCK")
			_desc = ini_read_string("modifiersdescriptions", _modifiername, "FUCK")
			ini_close()
			_colour = struct_get(modifiers[_t], "colour")
			draw_set_colour(_colour)
			draw_sprite(spr_modifiers, _icon, 0 + _xoffset + modifiercamxpos + 192, 540 + _yoffset)
			draw_text_transformed(192 + _xoffset + modifiercamxpos + 192, 348 + _yoffset, _name, 1.2, 1.2, 0)
			draw_text_ext_transformed( 192 + _xoffset + modifiercamxpos + 192, 396 + _yoffset, _desc, 40, 500, 0.9, 0.9, 0)
			_xoffset += 920
			
			draw_reset()
		}
		_t += 1
	}
}

if (room = modifierroom||room = startingmodifiers){
	var _text = "Current Score Bonus: " + string(global.scoregain*100) + "%\nPress R to reroll!"
	draw_set_colour(c_black)
	draw_set_valign(fa_bottom)
	draw_text(15, 1063, _text)
	draw_text(15, 1067, _text)
	draw_text(17, 1065, _text)
	draw_text(13, 1065, _text)
	draw_set_colour(c_white)
	draw_text(15, 1065, _text)
	draw_reset()
	if (room = startingmodifiers){
		var _warn = "SELECT ENOUGH MODIFIERS TO REACH ATLEAST 100%"
		if (global.scoregain >= 1){
			_warn = "GO AHEAD :)"
		}
		draw_set_halign(fa_right)
		draw_text(1905, 15, _warn)
		draw_reset()
	}
	if (room = modifierroom){
		var _warn = "SELECT ATLEAST ONE MORE MODIFIER!"
		if (modifierschose > 0){
			_warn = "GO AHEAD :)"
		}
		draw_set_halign(fa_right)
		draw_text(1905, 15, _warn)
		draw_reset()
	}
	if (modifierflash > 0){
		draw_set_alpha(modifierflash)
		modifierflash -= 0.03
		draw_rectangle(0, 0, 1920, 1080, false)
		draw_reset()
	}
}