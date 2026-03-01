draw_reset()

if (room = beanieprime){
	draw_healthbar(30, 1050, 930, 970, global.zanyhp, c_black, c_red, c_red, 0, true, false)
	draw_set_valign(fa_middle)
	draw_text(40, 1010, "HP: " + string(global.zanyhp) + "%")
	if (global.beaniebossphase = 1){
		if (instance_exists(obj_fleshjail)){
			draw_healthbar(30, 30, 1230, 110, (obj_fleshjail.hp/obj_fleshjail.hpmax)*100, c_black, #f2ce18, #f2ce18, 0, true, false)
			if (instance_exists(obj_flesheyespawn)){	
				draw_healthbar(30, 120, 1230, 130, (obj_fleshjail.eyehealtimer/obj_fleshjail.eyehealinterval[obj_fleshjail.phase-1])*100, c_black, #18cef2, #18cef2, 0, true, false)
			}else{
				draw_healthbar(30, 120, 1230, 130, (obj_fleshjail.eyetimer/obj_fleshjail.eyeinterval[obj_fleshjail.phase-1])*100, c_black, #18cef2, #18cef2, 0, true, false)
			}
			draw_set_halign(fa_center)
			draw_set_valign(fa_middle)
			var _xave = (30+1230)/2
			draw_text(_xave, 70, "FLESH JAIL")
		}
	}else{
		if (instance_exists(obj_beanieprime)){
			if (obj_beanieprime.phase > 0 && obj_beanieprime.phase < 3){
				draw_healthbar(30, 30, 1230, 110, (obj_beanieprime.hp/obj_beanieprime.hpmax)*100, c_black, #f2ce18, #f2ce18, 0, true, false)
				draw_healthbar(30, 120, 1230, 130, (obj_beanieprime.stamina/obj_beanieprime.staminamax)*100, c_black, #18cef2, #18cef2, 0, true, false)
				draw_set_halign(fa_center)
				draw_set_valign(fa_middle)
				var _xave = (30+1230)/2
				draw_text(_xave, 70, "BEANIE PRIME")
			}
		}
	}
}else{
	var _time = ""
	if (hours = 0){
		_time += "12"
	}else{
		_time += string(hours)
	}
	_time += " AM"
	_time += "\nTime: " + string((time + (hours*1800))/60)
	draw_set_colour(c_red)
	draw_text(18, 20, _time)
	draw_text(22, 20, _time)
	draw_text(20, 22, _time)
	draw_text(20, 18, _time)
	draw_set_colour(c_white)
	draw_text(20, 20, _time)
}

var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)

draw_reset()
draw_set_halign(fa_right)
draw_sprite(spr_speedrank, speedrank, 1920 + irandom_range(-3, 3), 0 + irandom_range(-3, 3))

draw_reset()
draw_set_halign(fa_right)
var _speed = (global.gamespeed*100) 
draw_text(1890, 380, "SPEED: " + string(_speed) + "%")
var _yoffset = string_height(_speed)
var _speedscore = string(floor(speedscore))
draw_text(1890, 380 + _yoffset, "SCORE(" + string(global.scoregain*100) + "%): " + string(_speedscore))
_yoffset += string_height(_speedscore)
var _checker = 0
var _name = ""
var _score = ""
var _colour = 0
var _bonus = ""
var _life = 0
var _size = 0.75
var _t = 0
repeat(array_length(speedbonuses)){
	_name = struct_get(speedbonuses[_checker], "name")
	_score = string(struct_get(speedbonuses[_checker], "score"))
	_colour = struct_get(speedbonuses[_checker], "colour")
	_life =  struct_get(speedbonuses[_checker], "timer")
	_bonus = "+" + _score + " " + _name
	_t = _life - 90
	_t = clamp(_t, 0, 30)
	_size = 0.5 + (0.25 * (_t/30))
	if (_colour != #ffffff){
		draw_set_colour(c_white)
	}else{
		draw_set_colour(c_black)
	}
	draw_text_transformed(1892, 380 + _yoffset, _bonus, _size, _size, 0)
	draw_text_transformed(1888, 380 + _yoffset, _bonus, _size, _size, 0)
	draw_text_transformed(1890, 382 + _yoffset, _bonus, _size, _size, 0)
	draw_text_transformed(1890, 378 + _yoffset, _bonus, _size, _size, 0)
	if (_life mod 30 >= 5){
		draw_set_colour(_colour)
	}
	draw_text_transformed(1890, 380 + _yoffset, _bonus, _size, _size, 0)
	struct_set(speedbonuses[_checker], "timer", _life - 1)
	_life =  struct_get(speedbonuses[_checker], "timer")
	if (_life < 0){
		array_delete(speedbonuses, _checker, 1)
		_checker -= 1
	}
	_checker += 1
	_yoffset += string_height(_name)*_size
}
draw_reset()