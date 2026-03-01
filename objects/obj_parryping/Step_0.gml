image_angle += 2

if (image_alpha > 0){
	image_alpha -= 0.015
}else{
	instance_destroy(self)
}

image_xscale = lerp(image_xscale, 0.5, 0.075)
image_yscale = lerp(image_yscale, 1.5, 0.075)