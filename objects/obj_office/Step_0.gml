if (global.hitpause > 0){
}else{
	if (!global.camflipped){
		if (keyboard_check(vk_space)){
			if (stillness < 1){
				stillness += 0.0175
			}
			obj_game.shake = 2
		}else{
			stillness = lerp(stillness, 0, 0.25)
			if (stillness < 0.2){
				stillness = 0
			}
		}
	}else{
		stillness = lerp(stillness, 0, 0.25)
		if (stillness < 0.2){
			stillness = 0
		}
	}
}