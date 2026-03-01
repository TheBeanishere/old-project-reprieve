if (collision_point(mouse_x, mouse_y, self, false, false)){
	if (mouse_check_button(mb_left)){
		var _change = 1
		if (keyboard_check(vk_shift)){
			_change = 20
		}
		if (cooldown = 0){
			cooldown = 8
			struct_set(obj_game.AIs, character, struct_get(obj_game.AIs, character) + _change)
			struct_set(obj_game.AIs, character, clamp(struct_get(obj_game.AIs, character), 0, 20))
			myai = struct_get(obj_game.AIs, character)
		}
	}
	if (mouse_check_button(mb_right)){
		var _change = -1
		if (keyboard_check(vk_shift)){
			_change = -20
		}
		if (cooldown = 0){
			cooldown = 8
			struct_set(obj_game.AIs, character, struct_get(obj_game.AIs, character) + _change)
			struct_set(obj_game.AIs, character, clamp(struct_get(obj_game.AIs, character), 0, 20))
			myai = struct_get(obj_game.AIs, character)
		}
	}
}

if (cooldown > 0){
	cooldown -= 1
}

image_alpha = 0.3 + ((myai/20) * 0.7)

image_index = imageid