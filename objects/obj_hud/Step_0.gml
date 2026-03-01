if (room = beanieprime){
}else{
	if (time > 1799){
		hours += 1
		time = 0
		if (hours > 5){
			array_push(global.scores, speedscore)
			room_goto(transition)
		}
	}

	if (global.hitpause <= 0){	
		time += 1 + (((global.gamespeed-1)/3)*2)
	}
}

speedscore -= (scoredrain*0.65)
if (speedscore < 0){
	speedscore = 0
}
if (speedscore > 110000-1){
	speedrank = 9
	scoredrain = 5
	scorebottom = 110000
	scoretop = 999999
}else if (speedscore > 85000-1){
	speedrank = 8
	scoredrain = 4
	scorebottom = 85000
	scoretop = 109999
}else if (speedscore > 57500-1){
	speedrank = 7
	scoredrain = 3
	scorebottom = 57500
	scoretop = 84999
}else if (speedscore > 33500-1){
	speedrank = 6
	scoredrain = 2.5
	scorebottom = 33500
	scoretop = 57499
}else if (speedscore > 23000-1){
	speedrank = 5
	scoredrain = 2
	scorebottom = 23000
	scoretop = 33499
}else if (speedscore > 12500-1){
	speedrank = 4
	scoredrain = 1.5
	scorebottom = 12500
	scoretop = 22999
}else if (speedscore > 7000-1){
	speedrank = 3
	scoredrain = 1
	scorebottom = 7000
	scoretop = 12499
}else if (speedscore > 2500-1){
	speedrank = 2
	scoredrain = 0.75
	scorebottom = 2500
	scoretop = 6999
}else if (speedscore > 0){
	speedrank = 1
	scoredrain = 0.5
	scorebottom = 1
	scoretop = 2499
}else{
	scoredrain = 0
	speedrank = 0
	scorebottom = 0
	scoretop = 1
}