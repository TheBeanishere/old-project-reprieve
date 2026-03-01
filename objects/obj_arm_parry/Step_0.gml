if (global.hitpause > 0){
	image_speed = 0
}else{
	x = obj_game.camxpos
	if (!global.camflipped && obj_office.stillness = 0){
		if (mouse_check_button_pressed(mb_right) && (!punch||punchagain)){
			punch = true
			punchagain = false
			image_index = 2
			px = mouse_x
			py = mouse_y
		}
	}
	if (punch){
		image_speed = 1
	}
	
	if (hitsmth){
		if (array_length(thingshit) > 0){
			if (global.hitpause = 0){
				if (array_length(thingshit) > 1){
					repeat(array_length(thingshit)-1){
						bonusadd("MULTI-PARRY", #00FF55, 550)
					}
				}
				instance_create_layer(0, 0, "boom", obj_parryflash)
				if (array_contains(thingshit, "whim")){
					var _d = array_get_index(thingshit, "whim")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					gamespeedchange(obj_whim.killtimer, obj_whim.killinterval)
					obj_whim.image_index = 0
					obj_whim.transanim = spr_whim_office_hit
					obj_whim.sprite_index = spr_whim_office_hit
					parrymistcreate(885, 300, "whim", 16)
					bonusadd("ANGER MANAGEMENT", struct_get(obj_game.colours, "whim"), 550)
				}
				if (array_contains(thingshit, "n")){
					var _d = array_get_index(thingshit, "n")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.25
					obj_n.transanim = spr_n_office_exit
					obj_n.image_index = 0
					obj_n.sprite_index = spr_n_office_exit
					parrymistcreate(670, 195, "n", 16)
					bonusadd("HEAD STRONG", struct_get(obj_game.colours, "n"), 950)
				}
				if (array_contains(thingshit, "wanton")){
					var _d = array_get_index(thingshit, "wanton")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.25
					obj_wanton.transanim = spr_wanton_office_hit
					obj_wanton.image_index = 0
					obj_wanton.sprite_index = spr_wanton_office_hit
					parrymistcreate(1170, 235, "wanton", 24)
					bonusadd("VOLOUNTARY CELIBACY", struct_get(obj_game.colours, "wanton"), 850)
				}
				if (array_contains(thingshit, "pompous")){
					var _d = array_get_index(thingshit, "pompous")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.25
					obj_pompous.transanim = spr_pompous_office_exit
					obj_pompous.image_index = 0
					obj_pompous.sprite_index = spr_pompous_office_exit
					parrymistcreate(350, 310, "pompous", 24)
					bonusadd("EAT THE RICH", struct_get(obj_game.colours, "pompous"), 1050)
				}
				if (array_contains(thingshit, "rancor")){
					var _d = array_get_index(thingshit, "rancor")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					gamespeedchange(obj_rancor.killtimer, obj_rancor.killinterval)
					obj_rancor.hits += 1
					if (obj_rancor.hits = obj_rancor.hitmax){
						obj_rancor.killtimer = obj_rancor.killinterval
						obj_rancor.stage = 0
						if (obj_rancor.side){
							parrymistcreate(75, 280, "rancor", 32)
						}else{
							parrymistcreate(1500, 280, "rancor", 32)
						}
						bonusadd("SELF-WORTH", struct_get(obj_game.colours, "rancor"), 550*obj_rancor.hits)
						obj_rancor.hits = 0
					}
					obj_rancor.side = -obj_rancor.side
				}
				if (array_contains(thingshit, "rancorclone")){
					var _d = array_get_index(thingshit, "rancorclone")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					gamespeedchange(obj_rancor_clone.killtimer, obj_rancor_clone.killinterval)
					obj_rancor_clone.killtimer = obj_rancor.killinterval
					obj_rancor_clone.stage = 0
					if (obj_rancor_clone.side){
						parrymistcreate(75, 280, "rancor", 32)
					}else{
						parrymistcreate(1500, 280, "rancor", 32)
					}
					bonusadd("SELF-WORTH", struct_get(obj_game.colours, "rancor"), 550)
					obj_rancor_clone.side = -obj_rancor_clone.side
				}
				if (array_contains(thingshit, "conceit")){
					var _d = array_get_index(thingshit, "conceit")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					if (modifieractive(22)){
						obj_conceit.stage = 1
						obj_conceit.image_blend = c_white
						obj_conceit.image_speed = 1
						obj_conceit.deathtimer = obj_conceit.deathinterval
					}else{
						global.gamespeed += 0.25
						obj_conceit.stage = 0
						obj_conceit.deathtimer = obj_conceit.deathinterval
						parrymistcreate(obj_conceit.x, obj_conceit.y, "conceit", 32)
						bonusadd("I SEE STARS", struct_get(obj_game.colours, "conceit"), 850)
					}
				}
				if (array_contains(thingshit, "qualm")){
					var _d = array_get_index(thingshit, "qualm")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					gamespeedchange(obj_qualm.killtimer, obj_qualm.killinterval)
					obj_qualm.sprite_index = spr_qualm_death
					obj_qualm.image_index = 0
					parrymistcreate(obj_qualm.x, obj_qualm.y, "qualm", 12)
					bonusadd("PEACEKEEPER", struct_get(obj_game.colours, "qualm"), 750)
				}
				if (array_contains(thingshit, "reap")){
					var _d = array_get_index(thingshit, "reap")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.25
					obj_reap.stuntime = 240
					repeat(6){
						with (instance_create_layer(obj_reap.x, obj_reap.y, "speed", obj_reapfx)){
							image_angle = irandom_range(0, 359)
						}
					}
					bonusadd("YOUR PURSUIT IS HOPELESS", struct_get(obj_game.colours, "reap"), 650)
					if (modifieractive(29)){
						var _r = irandom_range(0, 3)
						if (_r = 0){
							if (modifieractive(41)){
								obj_dozer.stage = 1
							}
							makecamstatic(5, 5)
							audio_play_sound(sfx_whim, 1, false)
							darkness()
							obj_whim.image_alpha = 1
							obj_whim.stage = 5
							obj_whim.transanim = spr_whim_office_enter
							obj_whim.image_index = 0
						}else if (_r = 1){
							makecamstatic(5, 5)
							audio_play_sound(sfx_n, 1, false)
							darkness()
							obj_n.image_alpha = 1
							obj_n.stage = 4
							obj_n.transanim = spr_n_office_enter
							obj_n.image_index = 0
						}else if (_r = 2){
							obj_rancor.stage = 3
							obj_rancor.movetimer = 1
						}else if (_r = 3){
							obj_caustic.stage = 1
							obj_caustic.movetimer = timerset(obj_caustic.moveinterval, 45, 5)
							obj_caustic.killtimer = obj_caustic.killinterval
							obj_caustic.warntimer = obj_caustic.warninterval
							obj_caustic.y = irandom_range(180, 540)
							obj_caustic.x = irandom_range(580, 1000)
						} 
					}
				}
				if (array_contains(thingshit, "caustic")){
					var _d = array_get_index(thingshit, "caustic")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.25
					obj_caustic.stage = 0
					parrymistcreate(obj_caustic.x, obj_caustic.y, "caustic", 28)
					bonusadd("I FORGIVE YOU", struct_get(obj_game.colours, "caustic"), 1050)
				}
				if (array_contains(thingshit, "dozer")){
					var _d = array_get_index(thingshit, "dozer")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.2
					obj_dozer.sprite_index = spr_dozer_fx
					obj_dozer.stage = 0
					parrymistcreate(obj_dozer.x, obj_dozer.y, "dozer", 28)
					bonusadd("GET A CLUE", struct_get(obj_game.colours, "dozer"), 950)
				}
				if (array_contains(thingshit, "blackened")){
					var _d = array_get_index(thingshit, "blackened")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.2
					obj_blackened.progress = 0
					parrymistcreate(obj_blackened.x, obj_blackened.y - 96, "blackened", 14)
					parrymistcreate(obj_blackened.x, obj_blackened.y - 96, "reap", 14)
					bonusadd("BACK OFF", struct_get(obj_game.colours, "blackened"), 1050)
					audio_play_sound(sfx_blackened, 1, false, 1, 0, 0.8)
				}
				if (array_contains(thingshit, "beanie")){
					var _d = array_get_index(thingshit, "beanie")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.2
					global.beaniedead = true
					obj_beanie.image_index = 1
					audio_stop_sound(sfx_beanie_aggro)
					parrymistcreate(940, 250, "beanie", 20)
					bonusadd("you killed her.", struct_get(obj_game.colours, "beanie"), 1050, 1800)
					audio_play_sound(sfx_beanie_bonk, 1, false, 1, 0, 0.8)
				}
				
				if (array_contains(thingshit, "fleshlaser")){
					var _d = array_get_index(thingshit, "fleshlaser")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					global.zanyhp = 100
					if (instance_exists(obj_fleshjail)){	
						obj_fleshjail.eyetimer -= 100
					}
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.2
					obj_fleshjail.hp -= 15
					parrymistcreate(mouse_x, mouse_y, "beanie", 12)
					bonusadd("RIDE THE LIGHTNING", struct_get(obj_game.colours, "beanie"), 800)
				}
				if (array_contains(thingshit, "flesheye")){
					var _d = array_get_index(thingshit, "flesheye")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					global.zanyhp = 100
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.2
					bonusadd("FLING THE CHILD", struct_get(obj_game.colours, "beanie"), 800)
				}
				if (array_contains(thingshit, "beanieprime")){
					var _d = array_get_index(thingshit, "beanieprime")
					array_delete(thingshit, _d, 1)
					var _p = random_range(0.8, 1.2)
					if (obj_beanieprime.state = "combo"){
						bonusadd("I was prepared :3", struct_get(obj_game.colours, "beanie"), 800)
					}else if (obj_beanieprime.sprite_index = spr_beaniePRIME_blast){
						bonusadd("BLAST D E N I E D", struct_get(obj_game.colours, "beanie"), 800)
					}else if (obj_beanieprime.stamina <= 0){
						bonusadd("KNOCK THE WIND", struct_get(obj_game.colours, "beanie"), 800)
						obj_beanieprime.staminadelay = obj_beanieprime.staminawinded
						obj_beanieprime.stamina = obj_beanieprime.staminamax
						obj_beanieprime.state = "idle"
					}else{
						bonusadd("EGO BREAKER", struct_get(obj_game.colours, "beanie"), 800)
					}
					global.zanyhp = 100
					audio_play_sound(sfx_hit, 1, false, 1, 0, _p)
					global.gamespeed += 0.2
					obj_beanieprime.hp -= obj_beanieprime.parrydmg
					parrymistcreate(obj_beanieprime.x, 360, "beanie", 12)
					obj_beanieprime.state = "stun"
					obj_beanieprime.statetime = 35
					obj_beanieprime.sprite_index = spr_beaniePRIME_parried
					obj_beanieprime.image_index = 0
				}
				
				obj_game.shake = 30
				hitsmth = false
			}
		}
	}
	
	if (floor(image_index) = 2 && !instance_exists(obj_parryfx)){
		hitsmth = false
		if (modifieractive(0)){
			if (obj_whim.stage = 5 && obj_whim.transanim != spr_whim_office_enter && obj_whim.transanim != spr_whim_office_hit){
				if (collision_point(px, py, obj_whim, false, true)){
					hitsmth = true
					obj_whim.killtimer = obj_whim.killinterval
					array_push(thingshit, "whim")
					global.hitpause += 15
				}
			}
		}
		if (modifieractive(3)){
			if (obj_n.stage = 4){
				if (obj_n.killtimer <= 70 && obj_n.sprite_index != spr_n_office_exit && obj_n.sprite_index != spr_n_office_hit){
					if (collision_point(px, py, obj_n, false, true)){
						hitsmth = true
						array_push(thingshit, "n")
						obj_n.killtimer = obj_n.killinterval
						global.hitpause += 15
					}
				}
			}
		}
		if (modifieractive(8)){
			if (obj_wanton.stage = 5){
				if (obj_wanton.killtimer <= obj_wanton.parrywindow){
					if (collision_point(px, py, obj_wanton, false, true)){
						hitsmth = true
						array_push(thingshit, "wanton")
						obj_wanton.killtimer = obj_wanton.killinterval
						global.hitpause += 15
					}
				}
			}
		}
		if (modifieractive(11)){
			if (obj_pompous.stage = 5){
				if (obj_pompous.killtimer <= 80){
					if (collision_point(px, py, obj_pompous, false, true)){
						hitsmth = true
						array_push(thingshit, "pompous")
						obj_pompous.killtimer = obj_pompous.killinterval
						global.hitpause += 15
					}
				}
			}
		}
		if (modifieractive(15)){
			if (obj_rancor.stage = 4){
				if (collision_point(px, py, obj_rancor, false, true)){
					hitsmth = true
					array_push(thingshit, "rancor")
					obj_rancor.killtimer = obj_rancor.killinterval
					global.hitpause += 15
				}
			}
		}
		if (modifieractive(15)){
			if (obj_rancor_clone.stage = 4){
				if (collision_point(px, py, obj_rancor_clone, false, true)){
					hitsmth = true
					array_push(thingshit, "rancorclone")
					obj_rancor_clone.killtimer = obj_rancor_clone.killinterval
					global.hitpause += 15
				}
			}
		}
		if (modifieractive(21)){
			if (obj_conceit.stage = 3){
				if (collision_point(px, py, obj_conceit, false, true)){
					if (obj_conceit.deathtimer <= 20){
						hitsmth = true
						array_push(thingshit, "conceit")
						obj_conceit.deathtimer = obj_conceit.deathinterval
						global.hitpause += 15
					}
				}
			}
		}
		if (modifieractive(24)){
			if (obj_qualm.active){
				if (collision_point(px, py, obj_qualm, false, true) && obj_qualm.invul = 0){
					var _p = random_range(0.7, 1.3)
					audio_play_sound(sfx_qualm_hit, 1, false, 2, 0, _p)
					obj_qualm.hits += 1
					obj_qualm.invul = 20
					parrymistcreate(obj_qualm.x, obj_qualm.y, "qualm", 3)
					if (obj_qualm.hits > 2){
						hitsmth = true
						array_push(thingshit, "qualm")
						global.hitpause += 15
					}else{
						punchagain = true
						obj_qualm.xdes = irandom_range(180, 1400)
						obj_qualm.ydes = irandom_range(180, 540)
					}
					obj_qualm.killtimer = obj_qualm.killinterval
				}
			}
		}
		if (modifieractive(27)){
			if (obj_reap.touchtime > 10 && obj_reap.stuntime <= 0){
				if (collision_point(px, py, obj_reap, false, true)){
					hitsmth = true
					array_push(thingshit, "reap")
					obj_reap.stuntime = 240
					global.hitpause += 15
				}
			}
		}
		if (modifieractive(30)){
			if (obj_caustic.stage = 2){
				if (collision_point(px, py, obj_caustic, false, true)){
					if (obj_caustic.killtimer <= 40){
						hitsmth = true
						array_push(thingshit, "caustic")
						global.hitpause += 15
						obj_caustic.killtimer = obj_caustic.killinterval
					}
				}
			}
		}
		if (modifieractive(39)){
			if (obj_dozer.stage = 2){
				if (collision_point(px, py, obj_dozer, false, true)){
					hitsmth = true
					array_push(thingshit, "dozer")
					global.hitpause += 15
					obj_dozer.killtimer = obj_dozer.killinterval
				}
			}
		}
		if (modifieractive(36)){
			if (collision_point(px, py, obj_blackened, false, true)){
				if (obj_blackened.progress >= obj_blackened.progcap-45){
					hitsmth = true
					array_push(thingshit, "blackened")
					global.hitpause += 15
				}
			}
		}
		if (modifieractive(45)){
			if (collision_point(px, py, obj_beanie, false, true)){
				if (obj_beanie.active && obj_beanie.image_index = 0){
					hitsmth = true
					array_push(thingshit, "beanie")
					global.hitpause += 15
				}
			}
		}
		
		if (instance_exists(obj_rockfx)){
			if (collision_point(px, py, obj_rockfx, false, true)){
				var _id = instance_place(px, py, obj_rockfx)
				_id.spdY = -18
				global.gamespeed += 0.05
				hitsmth = true
				if (collision_point(px, py, obj_n, false, true)){
					if (obj_n.stage = 4 && obj_n.sprite_index != spr_n_office_exit && obj_n.sprite_index != spr_n_office_hit){
						instance_create_layer(0, 0, "boom", obj_parryflash)
						var _p = random_range(0.8, 1.2)
						audio_play_sound(sfx_bonk, 1, false, 1, 0, _p)
						gamespeedchange(obj_n.killtimer, obj_n.killinterval)
						obj_n.transanim = spr_n_office_exit
						obj_n.image_index = 0
						bonusadd("RIPOSTE INTO N", struct_get(obj_game.colours, "n"), 950)
						bonusadd("ROCK PARRY WITH A PURPOSE!", #777777, 100)
					}else{
						bonusadd("Pointless rock parry.", #777777, 50)
					}
				}else if collision_point(px, py, obj_caustic, false, true){
					if (obj_caustic.stage = 2){
						instance_create_layer(0, 0, "boom", obj_parryflash)
						var _p = random_range(0.8, 1.2)
						audio_play_sound(sfx_bonk, 1, false, 1, 0, _p)
						audio_play_sound(sfx_caustic_pain, 1, false, 1, 0, _p)
						gamespeedchange(obj_caustic.killtimer, obj_caustic.killinterval)
						obj_caustic.stage = 0
						obj_caustic.killtimer = obj_caustic.killinterval
						bonusadd("RIPOSTE INTO CAUSTIC", struct_get(obj_game.colours, "caustic"), 1300)
						bonusadd("ROCK PARRY WITH A PURPOSE!", #777777, 100)
					}else{
						bonusadd("Pointless rock parry.", #777777, 50)
					}
				}else{
					bonusadd("Pointless rock parry.", #777777, 50)
				}
			}
		}
		
		if (instance_exists(obj_fleshjailaser)){
			if (collision_point(px, py, obj_fleshjailaser, false, true)){
				var _id = instance_place(px, py, obj_fleshjailaser)
				if (_id.parryable){
					instance_destroy(_id)
					global.hitpause += 15
					hitsmth = true
					array_push(thingshit, "fleshlaser")
				}	
			}
		}
		if (instance_exists(obj_flesheyespawn)){
			if (collision_point(px, py, obj_flesheyespawn, false, true)){
				var _id = instance_place(px, py, obj_flesheyespawn)
				if (_id.hit = true){
					_id.die = true
					_id.spd = irandom_range(2, 4)
					array_push(thingshit, "flesheye")
					global.hitpause += 15
				}else{
					_id.movetimer = 0
					_id.hit = true
				}
				hitsmth = true
			}
		}
		if (instance_exists(obj_beanieprime)){
			if (collision_point(px, py, obj_beanieprime, false, true)){
				if (obj_beanieprime.parryable){
					hitsmth = true
					array_push(thingshit, "beanieprime")
					obj_beanieprime.parryable = false
					obj_beanieprime.image_blend = c_white
					global.hitpause += 30
					audio_stop_sound(obj_beanieprime.voice)
					obj_beanieprime.voice = sfx_beanie_pain
					audio_play_sound(obj_beanieprime.voice, 1, false, obj_beanieprime.vgain, 0, random_range(0.9, 1.1))
				}
			}
		}
		
		if (hitsmth){
			punchagain = true
			var _p = random_range(0.8, 1.2)
			audio_play_sound(sfx_parry, 1, false, 1, 0, _p)
			instance_create_layer(px, py, "boom", obj_parryfx)
		}
	}
}