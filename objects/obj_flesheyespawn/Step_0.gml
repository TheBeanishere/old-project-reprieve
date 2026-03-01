if (!instance_exists(obj_fleshjail)){
	instance_destroy(self)
}else{
	if (die){
		xdes = 800
		ydes = 360
		direction = point_direction(x, y, 800, 360)
		image_angle += spinout
		spinout += 0.25
		speed += spd
		spd += 0.45
		var _bord = 25
		if (collision_rectangle(800 - _bord, 360 - _bord, 800 + _bord, 360 + _bord, self, true, false)){
			instance_destroy(self)
			global.hitpause += 15
			obj_game.shake = 30
			obj_fleshjail.hp -= 15
			parrymistcreate(x, y, "whim", 4)
		}
	}else{
		if (dmgtime > 0){
			dmgtime -= 1
		}else{
			dmgtime = 90
			playerdamageboss(dmg)
			obj_game.shake = 30
		}
		x = lerp(x, xdes, 0.15)
		y = lerp(y, ydes, 0.15)
		if (movetimer > 0){
			movetimer -= 1
		}else{
			movetimer = 100
			xdes = irandom_range(100, 1480)
			ydes = irandom_range(50, 670)
		}
	}
}