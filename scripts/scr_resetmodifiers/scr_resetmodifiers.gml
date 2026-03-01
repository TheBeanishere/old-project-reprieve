// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function modifieractive(_modifierid){
	var _g = struct_get(obj_game.modifiers[_modifierid], "active")
	return(_g)
}
function modifieraddtopool(_modifiers){
	var _t = 0
	repeat(array_length(_modifiers)){
		array_push(obj_game.modifierpool, _modifiers[_t])
		_t += 1
	}
}
function modifierenable(_modifier){
	struct_set(obj_game.modifiers[_modifier], "active", true)
	var _s = struct_get(obj_game.modifiers[_modifier], "score")
	global.scoregain += _s
	var _it = array_get_index(obj_game.modifierpool, _modifier)
	array_delete(obj_game.modifierpool, _it, 1)
	if (_modifier = 0){
		modifieraddtopool([1, 2])
		if (modifieractive(27) && modifieractive(3) && modifieractive(15) && modifieractive(30)){
			modifieraddtopool([29])
		}
		if (modifieractive(39)){
			modifieraddtopool([41])
		}
	}
	if (_modifier = 3){
		modifieraddtopool([4])
		if (modifieractive(0) && modifieractive(27) && modifieractive(15) && modifieractive(30)){
			modifieraddtopool([29])
		}
	}
	if (_modifier = 5){
		modifieraddtopool([6, 7])
	}
	if (_modifier = 8){
		modifieraddtopool([9, 10])
	}
	if (_modifier = 11){
		modifieraddtopool([12])
	}
	if (_modifier = 13){
		modifieraddtopool([14])
	}
	if (_modifier = 15){
		modifieraddtopool([16, 17])
		if (modifieractive(0) && modifieractive(3) && modifieractive(27) && modifieractive(30)){
			modifieraddtopool([29])
		}
	}
	if (_modifier = 18){
		modifieraddtopool([19, 20])
	}
	if (_modifier = 21){
		modifieraddtopool([22, 23])
	}
	if (_modifier = 24){
		modifieraddtopool([25, 26])
	}
	if (_modifier = 27){
		modifieraddtopool([28])
		if (modifieractive(0) && modifieractive(3) && modifieractive(15) && modifieractive(30)){
			modifieraddtopool([29])
		}
	}
	if (_modifier = 30){
		modifieraddtopool([31, 32])
		if (modifieractive(0) && modifieractive(3) && modifieractive(15) && modifieractive(27)){
			modifieraddtopool([29])
		}
	}
	if (_modifier = 33){
		modifieraddtopool([34, 35])
	}
	if (_modifier = 36){
		modifieraddtopool([37, 38])
	}
	if (_modifier = 39){
		modifieraddtopool([40])
		if (modifieractive(0)){
			modifieraddtopool([41])
		}
	}
	if (_modifier = 42){
		modifieraddtopool([44, 43])
	}
}
function scr_resetmodifiers(){
	modifierpool = [
		// whim
		0,
		// n
		3,
		// twoany
		5,
		// wanton
		8,
		// pompous
		11,
		// creep
		13,
		// rancor
		15,
		// stitchwork
		18,
		// conceit
		21,
		// qualm
		24,
		// reap
		27,
		// caustic
		30,
		// travis
		33,
		// blackened
		36,
		// dozer
		39,
		// silverroachy
		42
	]
	modifiers = [
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 0
		},
		{	
			"name" : "whim1",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.05,
			"icon" : 1
		},
		{	
			"name" : "whim2",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.08,
			"icon" : 2
		},
		{	
			"name" : "n",
			"active" : false,
			"colour" : struct_get(colours, "n"),
			"score" : 0.3,
			"icon" : 3
		},
		{	
			"name" : "n1",
			"active" : false,
			"colour" : struct_get(colours, "n"),
			"score" : 0.05,
			"icon" : 4
		},
		{	
			"name" : "twoany",
			"active" : false,
			"colour" : struct_get(colours, "twoany"),
			"score" : 0.3,
			"icon" : 5
		},
		{	
			"name" : "twoany1",
			"active" : false,
			"colour" : struct_get(colours, "twoany"),
			"score" : 0.05,
			"icon" : 6
		},
		{	
			"name" : "twoany2",
			"active" : false,
			"colour" : struct_get(colours, "twoany"),
			"score" : 0.1,
			"icon" : 7
		},
		{	
			"name" : "wanton",
			"active" : false,
			"colour" : struct_get(colours, "wanton"),
			"score" : 0.3,
			"icon" : 8
		},
		{	
			"name" : "wanton1",
			"active" : false,
			"colour" : struct_get(colours, "wanton"),
			"score" : 0.025,
			"icon" : 9
		},
		{	
			"name" : "wanton2",
			"active" : false,
			"colour" : struct_get(colours, "wanton"),
			"score" : 0.075,
			"icon" : 10
		},
		{	
			"name" : "pompous",
			"active" : false,
			"colour" : struct_get(colours, "pompous"),
			"score" : 0.3,
			"icon" : 11
		},
		{	
			"name" : "pompous1",
			"active" : false,
			"colour" : struct_get(colours, "pompous"),
			"score" : 0.2,
			"icon" : 12
		},
		{	
			"name" : "creep",
			"active" : false,
			"colour" : struct_get(colours, "creep"),
			"score" : 0.3,
			"icon" : 13
		},
		{	
			"name" : "creep1",
			"active" : false,
			"colour" : struct_get(colours, "creep"),
			"score" : 0.2,
			"icon" : 14
		},
		{	
			"name" : "rancor",
			"active" : false,
			"colour" : struct_get(colours, "rancor"),
			"score" : 0.3,
			"icon" : 15
		},
		{	
			"name" : "rancor1",
			"active" : false,
			"colour" : struct_get(colours, "rancor"),
			"score" : 0.05,
			"icon" : 16
		},
		{	
			"name" : "rancor2",
			"active" : false,
			"colour" : struct_get(colours, "rancor"),
			"score" : 0.05,
			"icon" : 17
		},
		{	
			"name" : "stitchwork",
			"active" : false,
			"colour" : struct_get(colours, "stitchwork"),
			"score" : 0.3,
			"icon" : 18
		},
		{	
			"name" : "stitchwork1",
			"active" : false,
			"colour" : struct_get(colours, "stitchwork"),
			"score" : 0.05,
			"icon" : 19
		},
		{	
			"name" : "stitchwork2",
			"active" : false,
			"colour" : struct_get(colours, "stitchwork"),
			"score" : 0.1,
			"icon" : 20
		},
		{	
			"name" : "conceit",
			"active" : false,
			"colour" : struct_get(colours, "conceit"),
			"score" : 0.3,
			"icon" : 21
		},
		{	
			"name" : "conceit1",
			"active" : false,
			"colour" : struct_get(colours, "conceit"),
			"score" : 0.15,
			"icon" : 22
		},
		{	
			"name" : "conceit2",
			"active" : false,
			"colour" : struct_get(colours, "conceit"),
			"score" : 0.05,
			"icon" : 23
		},
		{	
			"name" : "qualm",
			"active" : false,
			"colour" : struct_get(colours, "qualm"),
			"score" : 0.3,
			"icon" : 24
		},
		{	
			"name" : "qualm1",
			"active" : false,
			"colour" : struct_get(colours, "qualm"),
			"score" : 0.05,
			"icon" : 25
		},
		{	
			"name" : "qualm2",
			"active" : false,
			"colour" : struct_get(colours, "qualm"),
			"score" : 0.075,
			"icon" : 26
		},
		{	
			"name" : "reap",
			"active" : false,
			"colour" : struct_get(colours, "reap"),
			"score" : 0.3,
			"icon" : 27
		},
		{	
			"name" : "reap1",
			"active" : false,
			"colour" : struct_get(colours, "reap"),
			"score" : 0.05,
			"icon" : 28
		},
		{	
			"name" : "reap2",
			"active" : false,
			"colour" : struct_get(colours, "reap"),
			"score" : 0.15,
			"icon" : 29
		},
		{	
			"name" : "caustic",
			"active" : false,
			"colour" : struct_get(colours, "caustic"),
			"score" : 0.3,
			"icon" : 30
		},
		{	
			"name" : "caustic1",
			"active" : false,
			"colour" : struct_get(colours, "caustic"),
			"score" : 0.05,
			"icon" : 31
		},
		{	
			"name" : "caustic2",
			"active" : false,
			"colour" : struct_get(colours, "caustic"),
			"score" : 0.05,
			"icon" : 32
		},
		{	
			"name" : "travis",
			"active" : false,
			"colour" : struct_get(colours, "travis"),
			"score" : 0.3,
			"icon" : 33
		},
		{	
			"name" : "travis1",
			"active" : false,
			"colour" : struct_get(colours, "travis"),
			"score" : 0.05,
			"icon" : 34
		},
		{	
			"name" : "travis2",
			"active" : false,
			"colour" : struct_get(colours, "travis"),
			"score" : 0.1,
			"icon" : 35
		},
		{	
			"name" : "blackened",
			"active" : false,
			"colour" : struct_get(colours, "blackened"),
			"score" : 0.3,
			"icon" : 36
		},
		{	
			"name" : "blackened1",
			"active" : false,
			"colour" : struct_get(colours, "blackened"),
			"score" : 0.05,
			"icon" : 37
		},
		{	
			"name" : "blackened2",
			"active" : false,
			"colour" : struct_get(colours, "blackened"),
			"score" : 0.075,
			"icon" : 38
		},
		{	
			"name" : "dozer",
			"active" : false,
			"colour" : struct_get(colours, "dozer"),
			"score" : 0.3,
			"icon" : 39
		},
		{	
			"name" : "dozer1",
			"active" : false,
			"colour" : struct_get(colours, "dozer"),
			"score" : 0.05,
			"icon" : 40
		},
		{	
			"name" : "dozer2",
			"active" : false,
			"colour" : struct_get(colours, "dozer"),
			"score" : 0.1,
			"icon" : 41
		},
		{	
			"name" : "silverroachy",
			"active" : false,
			"colour" : struct_get(colours, "silverroachy"),
			"score" : 0.3,
			"icon" : 42
		},
		{	
			"name" : "silverroachy1",
			"active" : false,
			"colour" : struct_get(colours, "silverroachy"),
			"score" : 0.05,
			"icon" : 43
		},
		{	
			"name" : "silverroachy2",
			"active" : false,
			"colour" : struct_get(colours, "silverroachy"),
			"score" : 0.15,
			"icon" : 44
		},
		{	
			"name" : "beanie",
			"active" : false,
			"colour" : struct_get(colours, "beanie"),
			"score" : 0.3,
			"icon" : 46
		},
		{	
			"name" : "beanieboss",
			"active" : false,
			"colour" : struct_get(colours, "beanie"),
			"score" : 2,
			"icon" : 47
		},
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 48
		},
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 49
		},
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 50
		},
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 51
		},
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 52
		},
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 53
		},
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 54
		},
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 55
		},
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 56
		},
		{	
			"name" : "whim",
			"active" : false,
			"colour" : struct_get(colours, "whim"),
			"score" : 0.3,
			"icon" : 57
		}
	]
}