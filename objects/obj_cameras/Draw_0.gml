if (global.camflipped){
	image_index = global.cam - 1
	draw_self()
	
	var _s = 0
	var _c = global.cam
	
	if (modifieractive(15)){
		_s = obj_rancor.stage
		if (obj_rancor.side && _c = 7){
			draw_sprite(spr_rancor_cams_left, _s, x, y)
		}
		if (!obj_rancor.side && _c = 6){
			draw_sprite(spr_rancor_cams_right, _s, x, y)
		}
	}
	if (modifieractive(17)){
		_s = obj_rancor_clone.stage
		if (obj_rancor_clone.side && _c = 7){
			draw_sprite(spr_rancor_cams_left_1, _s, x, y)
		}
		if (!obj_rancor_clone.side && _c = 6){
			draw_sprite(spr_rancor_cams_right_1, _s, x, y)
		}
	}
	
	if (modifieractive(0)){
		_s = obj_whim.stage
		if ((_s = 1 && _c = 1)||(_s = 2 && _c = 2)||(_s = 3 && _c = 4)||(_s = 4 && _c = 5)||(_s = 6 && _c = 1)){
			draw_sprite(spr_whim_cams, _s-1, x, y)
		}
	}
	
	if (modifieractive(5)){
		_s = obj_2any.stage
		if ((_s = 1 && _c = 2)||(_s = 2 && _c = 3)||(_s = 3 && _c = 6)){
			draw_sprite(spr_2any_cams, _s-1, x, y)
		}
	}
	
	if (modifieractive(3)){
		_s = obj_n.stage
		if ((_s = 1 && _c = 1)||(_s = 2 && _c = 3)||(_s = 3 && _c = 5)){
			draw_sprite(spr_n_cams, _s-1, x, y)
		}
	}
	
	if (modifieractive(8)){
		_s = obj_wanton.stage
		if ((_s = 1 && _c = 1)||(_s = 2 && _c = 2)||(_s = 3 && _c = 3)||(_s = 4 && _c = 6)){
			draw_sprite(spr_wanton_cams, _s-1, x, y)
		}
	}
	
	if (modifieractive(11)){
		_s = obj_pompous.stage
		if ((_s = 1 && _c = 1)||(_s = 2 && _c = 2)||(_s = 3 && _c = 5)||(_s = 4 && _c = 7)){
			draw_sprite(spr_pompous_cams, _s-1, x, y)
		}
	}
	
	if (modifieractive(13)){
		_s = obj_creep.stage
		if (_c = 7){
			draw_sprite(spr_creep_cams, _s-1, x, y)
		}
	}
	
	if (modifieractive(33)){
		_s = obj_travis.side
		if (obj_travis.stage = 2){
			if ((_s = 1 && _c = 7)||(_s = -1 && _c = 6)){
				draw_sprite_ext(spr_travis_cams, 0, x, y, _s, 1, 0, c_white, 1)
			}
		}
	}
	
	if (shock > 0){
		if (global.hitpause <= 0){	
			shock -= 0.0175
		}
		draw_set_alpha(shock)
		draw_rectangle(0, 0, 1580, 720, false)
		draw_reset()
	}
	
	if (camstatic > 0){
		if (global.hitpause <= 0){
			camstatic -= 1
		}
		draw_set_colour(c_black)
		draw_rectangle(0, 0, 1580, 720, false)
		draw_set_colour(c_white)
		draw_set_halign(fa_center)
		draw_set_valign(fa_middle)
		draw_text(790, 360, "NO SIGNAL")
		draw_reset()
	}
}