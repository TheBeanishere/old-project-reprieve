if (global.hitpause > 0){
	image_speed = 0
}else{
	if (sprite_index = spr_beaniePRIME_chop_2){
		image_speed = 1
		if (floor(image_index) = 1 && !tablebreak){
			tablebreak = true
			with(instance_create_layer(600, 530, "desk", obj_shrapnel)){
				dirsend = -1
				sprite_index = spr_office_desk_sharpnel
			}
			with(instance_create_layer(1000,530, "desk", obj_shrapnel)){
				dirsend = 1
				sprite_index = spr_office_desk_sharpnel
				image_xscale = -1
			}
		}
	}
	if (fxtime > 0){
		fxtime -= 1
	}else{
		instance_create_layer(x, y, "room", obj_beanieprime_afterimage)
		if (phase = 2){
			instance_create_layer(x + 12, y, "room", obj_beanieprime_afterimage)
			instance_create_layer(x - 12, y, "room", obj_beanieprime_afterimage)
			instance_create_layer(x, y + 12, "room", obj_beanieprime_afterimage)
			instance_create_layer(x, y - 12, "room", obj_beanieprime_afterimage)
		}
		fxtime = 8
	}
	if (phase = 3){
		if (deathphase = 0){
			x = 800
			spritechangegood(spr_beaniePRIME_dying)
			if (deathdelay > 0){
				deathdelay -= 1
			}else{
				audio_stop_sound(voice)
				voice = sfx_beanie_deathspeech
				audio_play_sound(voice, 1, false, vgain)
				deathphase += 1
			}
		}else if (deathphase = 1){
			if (deathspeechtimer > 0){
				deathspeechtimer -= 1
			}else{
				spritechangegood(spr_beaniePRIME_death)
				audio_stop_sound(voice)
				voice = sfx_beanie_dying
				audio_play_sound(voice, 1, false, vgain)
				deathphase += 1
				y = 450
			}
		}else if (deathphase = 2){
			y -= 2
			if (deathtimer > 0){
				deathtimer -= 1
			}else{
				audio_stop_sound(voice)
				voice = sfx_beanie_boomdeath
				audio_play_sound(voice, 1, false, vgain)
				instance_create_layer(0, 0, "boom", obj_parryflash)
				deathphase += 1
			}
		}else if (deathphase = 3){
			y -= 1
			if (deathboomtimer mod 12 = 0){
				global.hitpause = 15
				repeat(12){
					parrymistcreate(x, y, "beanie", 3)
					parrymistcreate(x, y + 40, "beanie", 3)
					parrymistcreate(x, y + 40, "beanie", 3)
				}
				audio_stop_sound(voice)
				voice = sfx_beanie_boomdeath
				audio_play_sound(voice, 1, false, vgain, 0, random_range(0.8, 1.1))
			}
			if (deathboomtimer > 0){
				deathboomtimer -= 1
			}else{
				room_goto(beanieprimewin)
			}
		}
	}
	if (phase > 0 && phase < 3){
		if (hp <= 0){
			if (phase = 1){
				hp = hpmax
				phase += 1
				combomax = 2
				bonusadd("BEANIE PHASE INCREASE", #f2ce18, 12000)
			}else if (phase = 2){
				audio_stop_sound(mus_beanieboss_loop)
				bonusadd("she's dead. again. lmao.", #f2ce18, 12000)
				phase += 1
				audio_stop_sound(voice)
				voice = sfx_beanie_fatal
				audio_play_sound(voice, 1, false, vgain)
			}
		}
		if (state = "winded"){
			parryable = true
			sprite_index = spr_beaniePRIME_idle
			if (staminadelay > 0){
				staminadelay -= 1
			}else{
				state = "idle"
				stamina = staminamax
			}
		}
		if (state = "idle"||state = "stun"){
			parryable = false
			if (stamina <= 0){
				state = "winded"
				staminadelay = staminawinded
			}
			if (statetime > 0){
				statetime -= 1
			}else{
				var _rand = irandom_range(0, 2)
				if (_rand > 0){
					if (combometer < combomax && !(phase = 2 && hp <= 100)){
						state = "attack"
						var _doableattacks = []
						if (stamina > 0){
							array_push(_doableattacks, "punch")
						}
						if (stamina > 1){
							array_push(_doableattacks, "kick")
						}
						if (stamina > 2){
							array_push(_doableattacks, "chop")
						}
						if (stamina > 4){
							array_push(_doableattacks, "highkick")
						}
						var _attk = array_get(_doableattacks, irandom_range(0, array_length(_doableattacks)-1))
						combometer += 1
						stamina -= struct_get(costs, _attk)
						hit = false
						var _atkinfo = struct_get(attacks, _attk)
						sprite = struct_get(_atkinfo, "sprite")
						damage = struct_get(_atkinfo, "damage")
						parrystart = struct_get(_atkinfo, "parrystart")
						parryend = struct_get(_atkinfo, "parryend")
						hurtframe = struct_get(_atkinfo, "hurtframe")
						parrydmg = struct_get(_atkinfo, "parrydmg")
						spritechangegood(sprite)
						audio_stop_sound(voice)
						damagetar = mouse_x
						voice = choose(sfx_beanie_ATTACK_feelit, sfx_beanie_ATTACK_iwillbopyou)
						audio_play_sound(voice, 1, false, vgain)
					}else{
						if (combotype){
							var _attk = "beanieblast"
							hit = false
							var _atkinfo = struct_get(attacks, _attk)
							sprite = struct_get(_atkinfo, "sprite")
							damage = struct_get(_atkinfo, "damage")
							parrystart = struct_get(_atkinfo, "parrystart")
							parryend = struct_get(_atkinfo, "parryend")
							hurtframe = struct_get(_atkinfo, "hurtframe")
							parrydmg = struct_get(_atkinfo, "parrydmg")
							spritechangegood(sprite)
							audio_stop_sound(voice)
							damagetar = mouse_x
							voice = sfx_beanie_beanieblast
							audio_play_sound(voice, 1, false, vgain)
							state = "attack"
							comboattackprog = 0
							combotype = 0
						}else{
							var _doableattacks = ["chop", "kick", "punch"]
							var _attk = array_get(_doableattacks, irandom_range(0, array_length(_doableattacks)-1))
							var _atkinfo = struct_get(attacks, _attk)
							sprite = struct_get(_atkinfo, "sprite")
							damage = struct_get(_atkinfo, "damage")
							parrystart = struct_get(_atkinfo, "parrystart")
							parryend = struct_get(_atkinfo, "parryend")
							hurtframe = struct_get(_atkinfo, "hurtframe")
							parrydmg = struct_get(_atkinfo, "parrydmg")
							spritechangegood(sprite)
							audio_stop_sound(voice)
							damagetar = mouse_x
							voice = sfx_beanie_ATTACK_preparethyself
							audio_play_sound(voice, 1, false, vgain)
							damagetar = mouse_x
							combometer = 0
							state = "combo"
							combotype = 1
						}
						comboattackprog = 0
					}
				}else{
					state = "dodge"
					if (xdes = 800){
						xdes = choose(400, 1200)
					}else if (xdes = 400){
						xdes = choose(1200, 800)
					}else if (xdes = 1200){
						xdes = choose(800, 400)
					}
					spritechangegood(spr_beaniePRIME_dodge)
					if (xdes > x){
						image_xscale = -1
					}
				}
			}
		}else{
			if (state = "attack"){
				if (phase > 1){
					damagetar = lerp(damagetar, mouse_x, 0.075)
				}else{
					damagetar = lerp(damagetar, mouse_x, 0.055)
				}
				if (floor(image_index) > parrystart && floor(image_index) < parryend){
					if (sprite_index = spr_beaniePRIME_blast){
						if (phase = 1){	
							image_speed = 0.5
						}else{
							image_speed = 0.6
						}
					}else{
						if (phase = 1){	
							image_speed = 0.75
						}else{
							image_speed = 0.8
						}
					}
					if (!parryable){
						instance_create_layer((bbox_left + bbox_right)/2, y, "boom", obj_parryping)
					}
					parryable = true
					image_blend = c_red
				}else{
					if (phase = 1){	
						image_speed = 1
					}else{
						if (sprite_index = spr_beaniePRIME_blast){	
							image_speed = 1
						}else{
							image_speed = 1.65
						}
					}
					parryable = false
					image_blend = c_white
				}
				if (floor(image_index) = hurtframe && !hit){
					var _mx = mouse_x
					var _my = mouse_y
					if (point_in_rectangle(_mx, _my, damagetar - 200, 0, damagetar + 200, 720)){
						global.hitpause = 30
						global.zanyhp -= damage
						audio_play_sound(sfx_punch, 1, false, 4)
						obj_game.shake = 60
					}
					hit = true
				}
			}
			if (state = "combo"){
				if (phase > 1){
					damagetar = lerp(damagetar, mouse_x, 0.065)
				}else{
					damagetar = lerp(damagetar, mouse_x, 0.045)
				}
				if (floor(image_index) > parrystart && floor(image_index) < parryend && comboattackprog > 2){
					if (phase = 1){	
						image_speed = 0.55
					}else{
						image_speed = 0.7
					}
					if (!parryable){
						instance_create_layer((bbox_left + bbox_right)/2, y, "boom", obj_parryping)
					}
					parryable = true
					image_blend = c_red
				}else{
					if (phase = 1){	
						image_speed = 1
					}else{
						image_speed = 1.65
					}
					parryable = false
					image_blend = c_white
				}
				if (floor(image_index) = hurtframe && !hit){
					var _mx = mouse_x
					var _my = mouse_y
					if (point_in_rectangle(_mx, _my, damagetar - 200, 0, damagetar + 200, 720)){
						global.hitpause = 15 + (15*comboattackprog)
						global.zanyhp -= damage + (5 * comboattackprog)
						audio_play_sound(sfx_punch, 1, false, 4)
						obj_game.shake = 60
					}
					hit = true
				}
			}
			if (state = "dodge"){
				if (phase = 1){
					x = lerp(x, xdes, 0.25)
				}else{
					x = lerp(x, xdes, 0.4)
				}
			}
		}
	}
	if (phase = 0){
		if (introphase = 0){
			if (killflesh > 0){
				parrymistcreate(800, 360, "beanie", floor(random_range(0, 2)))
				killflesh -= 1
				if (killflesh = 1){
					global.hitpause = 45
					obj_game.shake = 100
					parrymistcreate(800, 360, "beanie", 65)
					audio_play_sound(sfx_fleshjail_death, 1, false)
					instance_create_layer(x, y, "speed", obj_parryflash)
				}
			}else{
				introphase += 1
				if (global.beaniebossphase > 2){
					instance_destroy(obj_desk)
					instance_destroy(obj_travisplush)
					instance_destroy(obj_monitor_fake)
					audio_play_sound(sfx_tablebreak, 1, false, 5)
					with(instance_create_layer(790, 380, "desk", obj_shrapnel)){
						dirsend = -1
						sprite_index = spr_office_monitor
					}
					with(instance_create_layer(1171, 380, "desk", obj_shrapnel)){
						dirsend = 1
						sprite_index = spr_office_travis
					}
					spritechangegood(spr_beaniePRIME_chop_2)
					global.hitpause = 30
				}
			}
		}else if (introphase = 1){
			if (global.beaniebossphase > 2){	
				phase = 1
			}
			x = irandom_range(790, 810)
			y = irandom_range(230, 250)
			if (spawntimer > 0){
				spawntimer -= 1
				if (spawntimer = 1){
					global.hitpause = 30
					instance_create_layer(x, y, "speed", obj_parryflash)
				}
			}else{
				image_speed = 1
				spritechangegood(spr_beaniePRIME_spawn)
				introphase += 1
				voice = sfx_beanie_introspeech
				audio_play_sound(voice, 1, false, vgain)
				audio_play_sound(mus_beanieboss, 1, true, 1)
			}
		}else if (introphase = 2){
			if (monologuetime > 0){
				if (monologuetime = 41){
					audio_stop_sound(mus_beanieboss)
					audio_play_sound(mus_beanieboss_loop, 1, true)
				}
				monologuetime -= 1
				if (monologuetime = 993-30){
					spritechangegood(spr_beaniePRIME_chop_1)
				}
				if (monologuetime = 955-30){
					instance_destroy(obj_desk)
					instance_destroy(obj_travisplush)
					instance_destroy(obj_monitor_fake)
					audio_play_sound(sfx_tablebreak, 1, false, 5)
					with(instance_create_layer(790, 380, "desk", obj_shrapnel)){
						dirsend = -1
						sprite_index = spr_office_monitor
					}
					with(instance_create_layer(1171, 380, "desk", obj_shrapnel)){
						dirsend = 1
						sprite_index = spr_office_travis
					}
					spritechangegood(spr_beaniePRIME_chop_2)
					global.hitpause = 30
				}
			}else{
				phase += 1
				spritechangegood(spr_beaniePRIME_idle)
				global.beaniebossphase += 1
			}
		}
	}
}