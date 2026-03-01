// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function bonusadd(_name, _colour, _score, _time){
	var _struct = {}
	var _s = floor(_score*global.scoregain)
	_s /= 1.65
	_s /= 10
	_s = floor(_s)
	_s *= 10
	if (is_undefined(_time)){
		_struct = {
			"name" : _name,
			"colour" : _colour,
			"score" : _s,
			"timer" : 300
		}
	}else{
		_struct = {
			"name" : _name,
			"colour" : _colour,
			"score" : _s,
			"timer" : _time
		}
	}
	obj_hud.speedscore += _s
	obj_hud.totalspeedscore += _s
	array_push(obj_hud.speedbonuses, _struct)
}