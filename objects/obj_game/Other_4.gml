audio_stop_all()

global.cam = 1
global.camflipped = false
camxpos = 150
global.rock = false
global.hitpause = 0
global.gamespeed = 1
shake = 0
modifiercamxpos = 0

if (room = finalrank){
	global.animscores = []
	scoreprog = 0
	finalscorefade = 1
	finalscoreprog = 0
	finalranking = 0
}

if (room = menu){
	audio_play_sound(mus_menu, 1, true, 0.7)
}

if (room = transition){
	audio_play_sound(mus_more, 1, true, 0.7)
}
if (room = finalrank){
	modifyprog = 0
	var _t = 0
	repeat(array_length(modifiers)){
		if (struct_get(modifiers[_t], "active") = true){
			modifyprog += 1
		}
		_t += 1
	}
	audio_play_sound(mus_finalrank, 1, true, 0.7)
}

if (room = game){
	audio_play_sound(mus_game, 1, true, 0.8)
	audio_sound_pitch(mus_game, 1)
	if (modifieractive(27)){
		audio_play_sound(sfx_reap, 1, true)
	}
}

if (room = gameover){
	audio_play_sound(mus_dead, 1, false)
}

if (room = modifierroom||room = startingmodifiers){
	modifierschose = 0
	audio_play_sound(mus_modifierselect, 1, true, 0.7)
	if (global.beaniedead){
		var _temparray = []
		array_copy(_temparray, 0, modifierpool, 0, array_length(modifierpool))
		var _r = 0
		var _rand = 0
		var _x = 192
		var _y = 288
		var _tick = 0
		var _spawnmessage = ""
		var _n = ""
		var _id = 0
		var _reps = array_length(_temparray)
		_reps = clamp(_reps, 1, 4)
		scr_resetmodifiers()
		modifieraddtopool([46])
		repeat(_reps){
			_r = array_get_index(_temparray, 46)
			randmodifier = 46
			_id = instance_create_layer(_x, _y, "Instances", obj_modifier)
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
	}else{
		if (room = startingmodifiers){
			global.gamespeed = 1
			global.laps = 1
			global.scores = []
			global.scoregain = 0
			scr_resetmodifiers()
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
					if (_tick = 0){
						_r = array_get_index(_temparray, 0)
					}else if (_tick = 1){
						_r = array_get_index(_temparray, 3)
					}else if (_tick = 2){
						_r = array_get_index(_temparray, choose(13, 18))
					}else if (_tick = 3){
						_r = array_get_index(_temparray, choose(27, 24, 21, 5, 8, 11, 15, 30))
					} 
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
		}else{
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
	}
}