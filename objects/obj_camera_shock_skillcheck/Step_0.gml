y = obj_camera_shock.y
if (delay > 0){
	delay -= 1
}else{
	if (skillchecked){
		
	}
	if (place_meeting(x, y, obj_camera_shock)){
		x += 2
	}else{
		x += 4
	}
	if (x > 1500){
		instance_destroy(self)
		obj_camera_shock.shocking = false
	}
}

if (!global.camflipped){
	obj_camera_shock.shocking = false
	instance_destroy(self)
}