// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function camshock(_cam){
	audio_play_sound(sfx_shock, 1, false)
	obj_cameras.shock = 0.8
	if (modifieractive(0)){
		if (modifieractive(2)){
			if (_cam = 1){
				if (obj_whim.stage = 6){
					obj_whim.stage = 0
					obj_whim.killtimer = obj_whim.killinterval
					bonusadd("SHOCK THERAPY", struct_get(obj_game.colours, "whim"), 360)
				}
			}
		}
	}
	if (modifieractive(13)){
		if (_cam = 7){
			if (obj_creep.stage > 1){
				bonusadd("check your back.", struct_get(obj_game.colours, "creep"), 300 + (550 * (obj_creep.stage-2)))
				obj_creep.stage = 1
				makecamstatic(7, 7)
				global.hitpause = 15
				obj_game.shake = 45
				obj_creep.movetimer = timerset(obj_creep.moveinterval, 45, 4)
			}
		}
	}
	if (modifieractive(18)){
		if (_cam = obj_stitchwork.camdes && obj_stitchwork.active){
			obj_stitchwork.shocks += 1
			obj_stitchwork.camdes = irandom_range(1, 7)
			obj_stitchwork.killtimer = obj_stitchwork.killinterval
			if (obj_stitchwork.shocks = obj_stitchwork.shockmax){
				obj_stitchwork.active = false
				obj_stitchwork.killtimer = obj_stitchwork.killinterval
				parrymistcreate(790, 360, "stitchwork", 18)
				audio_stop_sound(sfx_stitchwork)
				global.hitpause = 15
				obj_game.shake = 45
				obj_stitchwork.shocks = 0
				bonusadd("BURN THE FARM", struct_get(obj_game.colours, "stitchwork"), 750)
			}
		}
	}
	if (modifieractive(33)){
		if (obj_travis.stage = 2){
			if ((obj_travis.side = 1 && _cam = 7)||(obj_travis.side = -1 && _cam = 6)){
				obj_travis.stage = 0
				audio_play_sound(sfx_travis_scream, 1, false)
				bonusadd("CONDUCTOR", struct_get(obj_game.colours, "travis"), 550)
			}
		}
	}
	if (modifieractive(42)){
		if (obj_silverroachy.progress >= obj_silverroachy.progcap/3){
			bonusadd("ANTI-VIRUS", struct_get(obj_game.colours, "silverroachy"), 1250)
		}
		obj_silverroachy.progress = 0
	}
}