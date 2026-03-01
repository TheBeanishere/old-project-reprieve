if (global.hitpause > 0){
}else{
	spdy += 0.45
	spin += 0.75

	image_angle += spin*dirsend
	x += spdx
	y += spdy

	if (lifetime > 0){
		lifetime -= 1
	}else{
		instance_destroy(self)
	}
}