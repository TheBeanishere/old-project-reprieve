lifetime += 1
spdY += 0.115
y += spdY
if (lifetime > 180){
	if (fade > 0){
		fade -= 0.02
	}else{
		instance_destroy(self)
	}
}

if (global.laps < 2){
	instance_destroy(self)
}