if (global.hitpause > 0){
}else{
	x = xorigin + irandom_range(-5, 5)
	y = yorigin + irandom_range(-5, 5)
	image_alpha -= 0.0125
	if (image_alpha < 0){
		instance_destroy(self)
	}
}