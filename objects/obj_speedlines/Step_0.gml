if (global.hitpause > 0){
	image_speed = 0
}else{
	image_speed = 1
	image_xscale = lerp(image_xscale, 3 - (1.25*(global.gamespeed-1)/3), 0.15)
	image_yscale = lerp(image_yscale, 3 - (1.25*(global.gamespeed-1)/3), 0.15)
	image_xscale = clamp(image_xscale, 3, 1.75)
	image_yscale = clamp(image_yscale, 3, 1.75)
	image_alpha = lerp(image_alpha, (0 + (0.4*(global.gamespeed-1)/3))/1.65, 0.15)
	x = 960 + irandom_range(-global.gamespeed*2, global.gamespeed*2)
	y = 540 + irandom_range(-global.gamespeed*2, global.gamespeed*2)
	image_angle = 0 + irandom_range(-global.gamespeed, global.gamespeed)
}