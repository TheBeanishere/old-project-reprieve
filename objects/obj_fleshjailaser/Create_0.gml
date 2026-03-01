if (!instance_exists(obj_fleshjail)){
	instance_destroy(self)
}else{
	warnings = [70, 50, 40]

	image_alpha = 0.8

	warntime = warnings[obj_fleshjail.phase-1]
	active = false
	hit = false
	parryable = false
}