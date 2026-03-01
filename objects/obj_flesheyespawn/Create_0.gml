if (!instance_exists(obj_fleshjail)){
	instance_destroy(self)
}else{
	hit = false
	die = false
	movetimer = 50
	dmgtime = 80
	dmgs = [1, 2, 5]
	dmg = dmgs[obj_fleshjail.phase-1]
	spinout = 0
	spd = 0

	xdes = irandom_range(100, 1480)
	ydes = irandom_range(50, 670)
}