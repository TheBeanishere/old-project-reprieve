if (global.hitpause <= 0){
	spdY += 0.9

	y += spdY 
	x += spdX

	if (image_alpha > 0){
		image_alpha -= random_range(0.01, 0.02)
	}else{
		instance_destroy(self)
	}

	image_angle += anglechange
}