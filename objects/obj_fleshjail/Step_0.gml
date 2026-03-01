hp = clamp(hp, -1, hpmax)
if (global.beaniebossphase > 1){
	hp = -10
	phase = 3
}
if (hp <= 0){
	hp = hpmax
	instance_create_layer(256, 180, "eyespawn", obj_flesheyespawn)
	instance_create_layer(512, 180, "eyespawn", obj_flesheyespawn)
	instance_create_layer(768, 180, "eyespawn", obj_flesheyespawn)
	parrymistcreate(800, 360, "beanie", 300)
	if (phase = 3){
		instance_destroy(obj_flesheyespawn)
		instance_destroy(obj_fleshjailaser)
		bonusadd("YOU FREED HER", #f2ce18, 4000, 600)
		instance_destroy(self)
		instance_create_layer(800, 200, "room", obj_beanieprime)
		if (global.beaniebossphase < 2){
			global.beaniebossphase += 1
		}
	}else{
		bonusadd("FLESH JAIL PHASE INCREASE", #f2ce18, 555, 600)
		phase += 2
		if (phase = 3){
			hpmax = 130
			hp = hpmax
		}
	}
}
if (global.hitpause > 0){
	image_speed = 0
}else{
	image_speed = 1
	if (lasertimer > 0){
		lasertimer -= 1
	}else{
		lasertimer = laserinterval[phase-1]
		instance_create_layer(mouse_x, 360, "projectile", obj_fleshjailaser)
		if (phase > 2){
			instance_create_layer(mouse_x - 240, 360, "projectile", obj_fleshjailaser)
			instance_create_layer(mouse_x + 240, 360, "projectile", obj_fleshjailaser)
		}
	}
	if (instance_exists(obj_flesheyespawn)){
		if (eyehealtimer > 0){
			eyehealtimer -= 1
		}else{
			with(obj_flesheyespawn){
				parrymistcreate(x, y, "beanie", 8)
				global.hitpause += 15
				obj_game.shake += 30
				obj_fleshjail.hp += obj_fleshjail.hpmax/10
				instance_destroy(self)
			}
			eyehealtimer = eyehealinterval[phase-1]
		}
	}else{
		if (eyetimer > 0){
			eyetimer -= 1
		}else{
			instance_create_layer(256, 180, "eyespawn", obj_flesheyespawn)
			instance_create_layer(512, 180, "eyespawn", obj_flesheyespawn)
			instance_create_layer(768, 180, "eyespawn", obj_flesheyespawn)
			eyetimer = eyeinterval[phase-1]
		}
	}
}