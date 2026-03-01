if (global.hitpause > 0){
	image_speed = 0
}else{
	x = xoffset + obj_game.camxpos
	image_speed = 1 + ((global.gamespeed-1/3)*0.75)
	if (!global.camflipped && global.rock && !global.gun && obj_office.stillness = 0){
		y = lerp(y, 720, 0.15)
		if (keyboard_check_pressed(vk_shift)){
			if (sprite_index != spr_arm_rock_throw){
				sprite_index = spr_arm_rock_throw
				image_index = 0
				audio_stop_sound(sfx_throw)
				tx = mouse_x
				ty = mouse_y
			}
		}
	}
	if (global.hitpause = 0){
		if (hitn){
			hitn = false
			instance_create_layer(0, 0, "boom", obj_parryflash)
			var _p = random_range(0.8, 1.2)
			audio_play_sound(sfx_bonk, 1, false, 1, 0, _p)
			obj_n.rocks += 1
			gamespeedchange(obj_n.killtimer, obj_n.killinterval)
			bonusadd("BLUNT", struct_get(obj_game.colours, "n"), 750)
			obj_n.transanim = spr_n_office_hit
			obj_n.image_index = 0
			obj_n.sprite_index = spr_n_office_hit
		}
		if (hitcaustic){
			hitcaustic = false
			instance_create_layer(0, 0, "boom", obj_parryflash)
			var _p = random_range(0.8, 1.2)
			audio_play_sound(sfx_bonk, 1, false, 1, 0, _p)
			audio_play_sound(sfx_caustic_pain, 1, false, 1, 0, _p)
			gamespeedchange(obj_caustic.killtimer, obj_caustic.killinterval)
			obj_caustic.stage = 0
			obj_caustic.killtimer = obj_caustic.killinterval
			bonusadd("I AM SANGUINE", struct_get(obj_game.colours, "caustic"), 1000)
		}
	}

	if (sprite_index = spr_arm_rock_throw){
		if (floor(image_index) > 6 && !rocked){
			rocked = true
			instance_create_layer(tx, ty, "desk", obj_rockfx)
			if (modifieractive(3)){
				if (obj_n.stage = 4 && obj_n.transanim != spr_n_office_enter && obj_n.transanim != spr_n_office_exit && obj_n.rocks < obj_n.rockmax){
					if (collision_point(tx, ty, obj_n, false, true)){
						hitn = true
						global.hitpause += 15
					}
				}
			}
			if (modifieractive(30)){
				if (obj_caustic.stage = 2){
					if (collision_point(tx, ty, obj_caustic, false, true)){
						hitcaustic = true
						global.hitpause += 15
					}
				}
			}
		}
		if (floor(image_index) = 6 && !audio_is_playing(sfx_throw)){
			audio_play_sound(sfx_throw, 1, false)
		}
	}
}