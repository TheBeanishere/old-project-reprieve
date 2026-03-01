if (keyboard_check_pressed(vk_f4)||keyboard_check_pressed(vk_f11)){
	window_set_fullscreen(!window_get_fullscreen())
}

if (room = init){
	room_goto(boot)
}

if (global.gamespeed > 1){
	global.gamespeed -= (0.005/60)
	global.gamespeed = clamp(global.gamespeed, 1, 4)
}

if (room = beanieprimewin){
	if (keyboard_check_pressed(vk_enter)){
		game_restart()
	}
}

if (room = boot){
	if (keyboard_check_pressed(vk_enter)){
		boottime = 1
	}
	
	if (boottime > 0){
		boottime -= 1
	}else{
		bootblack = 1
		boottype += 1
		boottime = 210
		if (boottype = 4){
			room_goto(menu)
		}
	}
	
	if (bootblack > 0){
		bootblack -= 0.01
	}
}

if (room = menu){
	if (keyboard_check_pressed(vk_enter)){
		room_goto(startingmodifiers)
	}
}

if (room = game){
	if (keyboard_check_pressed(ord("T"))){
		obj_whim.stage = 4
		obj_n.stage = 3
		obj_wanton.stage = 4
		obj_pompous.stage = 4
		obj_whim.movetimer = 0
		obj_n.movetimer = 0
		obj_wanton.movetimer = 0
		obj_pompous.movetimer = 0
	}
	
	if (lapalpha > 0){
		lapalpha -= 0.005
	}
	if (keyboard_check_pressed(ord("R"))){
		room_goto(game)
	}
	if (keyboard_check_pressed(vk_escape)){
		room_goto(menu)
	}

	
	if (global.camflipped||instance_exists(obj_jumpscare)){
		if (shake > 0){
			shake -= 1
			var _rx = choose(-7, 7) * (shake/15)
			var _ry = choose(-7, 7) * (shake/15)
			camera_set_view_pos(view_camera[0], 150 + _rx, _ry)
		}else{
			camera_set_view_pos(view_camera[0], 150, 0)
		}
	}else{
		var _mx = device_mouse_x_to_gui(0)
		camxpos = 300 * (_mx/1920)
		if (shake > 0){
			shake -= 1
			var _rx = choose(-7, 7) * (shake/15)
			var _ry = choose(-7, 7) * (shake/15)
			camera_set_view_pos(view_camera[0], camxpos + _rx, _ry)
		}else{
			camera_set_view_pos(view_camera[0], camxpos, 0)
		}
	}
	if (global.hitpause > 0){
		global.hitpause -= 1.25
	}
	
	audio_sound_pitch(mus_game, 0.9 + (((global.gamespeed-1)/3)*0.1))
}

if (room = beanieprime){
	if (global.zanyhp <= 0){
		if (global.beaniebossphase = 1){
			killscreen("Flesh Jail", "THE JAIL MUST HOLD", "beanie", spr_death_analog, death_analog)
		}else{
			var _death = choose("Don't cry! You'll look ugly.", "Try again, it'd be helpful.", "BITCH!!", "I guess I'm, in my prime, huh?", "L, you loser.", "Have you tried not sucking??")
			killscreen("Beanie Prime", _death, "beanie", spr_death_analog, death_analog)
		}
	}
	var _mx = device_mouse_x_to_gui(0)
	camxpos = 300 * (_mx/1920)
	if (shake > 0){
		shake -= 1
		var _rx = choose(-7, 7) * (shake/15)
		var _ry = choose(-7, 7) * (shake/15)
		camera_set_view_pos(view_camera[0], camxpos + _rx, _ry)
	}else{
		camera_set_view_pos(view_camera[0], camxpos, 0)
	}
	if (global.hitpause > 0){
		global.hitpause -= 1.25
	}
}

if (room = gameover){
	if (keyboard_check_pressed(vk_enter)){
		if (global.beanieboss){
			global.zanyhp = 100
			room_goto(beanieprime)
		}else{
			room_goto(game)
		}
	}
	if (keyboard_check_pressed(vk_escape)){
		room_goto(finalrank)
	}
}

if (room = transition){
	if (keyboard_check_pressed(vk_enter)){
		room_goto(modifierroom)
		global.laps += 1
	}
	if (keyboard_check_pressed(vk_escape)){
		room_goto(finalrank)
	}
}

if (room = currentmodifiers){
	if (mouse_wheel_up()){
		modifiercamxpos -= 72
	}
	if (mouse_wheel_down()){
		modifiercamxpos += 72
	}
	modifiercamxpos = clamp(modifiercamxpos, -99999, 0)
	if (keyboard_check_pressed(vk_enter)){
		room_goto(game)
	}
}

if (room = modifierroom||room = startingmodifiers){
	if (array_length(modifierpool) = 0){
		room_goto(currentmodifiers)
	}
	if ((keyboard_check_pressed(ord("R"))|| instance_number(obj_modifier) = 0) && !global.beaniedead){
		modifierflash = 1
		repeat(instance_number(obj_modifier)){
			instance_destroy(obj_modifier)
		}
		if (array_length(modifierpool) > 0){
			var _temparray = []
			array_copy(_temparray, 0, modifierpool, 0, array_length(modifierpool))
			var _r = irandom_range(0, array_length(_temparray)-1)
			var _rand = array_get(_temparray, _r)
			var _x = 192
			var _y = 288
			var _tick = 0
			var _spawnmessage = ""
			var _n = ""
			var _id = 0
			var _reps = array_length(_temparray)
			_reps = clamp(_reps, 1, 4)
			repeat(_reps){
				_r = irandom_range(0, array_length(_temparray)-1)
				_rand = array_get(_temparray, _r)
				randmodifier = _rand
				_id = instance_create_layer(_x, _y, "Instances", obj_modifier)
				array_delete(_temparray, array_get_index(_temparray, _rand), 1)
				_tick += 1
				if (_tick = 1){
					_x = 1152
				}
				if (_tick = 2){
					_x = 192
					_y = 736
				}
				if (_tick = 3){
					_x = 1152
				}
				_n = _id.name
				_spawnmessage += _n + "\n"
			}
		}
	}
	scrolloffset += 3
	if (scrolloffset > 359){
		scrolloffset = 0
	}
	if (keyboard_check_pressed(vk_enter)){
		if (room = modifierroom && modifierschose > 0){	
			room_goto(currentmodifiers)
		}
		if (room = startingmodifiers && global.scoregain >= 0){	
			room_goto(currentmodifiers)
		}
	}
}

if (room = finalrank){
	if (finalscoreprog > -1){
		if (scoreprog < array_length(global.scores)){
			if (animscoretime > 0){
				animscoretime -= 1
			}else{
				animscoretime = 75
				array_push(global.animscores, global.scores[scoreprog])
				scoreprog += 1
				audio_play_sound(sfx_finalrank, 1, false, 1.3)
			}
			if (keyboard_check_pressed(vk_enter)){
				animscoretime = 1
			}
		}else{
			if (finalscoreprog = 0){
				if (keyboard_check_pressed(vk_enter)){
					finalscoreprog += 1
					audio_play_sound(sfx_finalrank, 1, false, 1.3, 0, 0.85)
				}
			}else{
				if (keyboard_check_pressed(vk_enter)){
					global.gamespeed = 1
					global.laps = 0
					scr_resetmodifiers()
					room_goto(menu)
				}
				if (finalscorefade > 0){
					finalscorefade -= 0.03
				}
			}
		}
	}else{
		if (modifyprog > 0){
			if (modifytime > 0){
				modifytime -= 1
			}else{
				modifyprog -= 3
				modifytime = 8
				audio_play_sound(sfx_modifieradd, 1, false, 1, 0, 1.2 - (0.3 * (modifyprog/44)))
			}
		}else{
			finalscoreprog += 1
		}
		if (finalscorefade > 0){
			finalscorefade -= 0.03
		}
		if (keyboard_check_pressed(vk_enter)){
			modifyprog = 0
			finalscoreprog = 0
		}
	}
}