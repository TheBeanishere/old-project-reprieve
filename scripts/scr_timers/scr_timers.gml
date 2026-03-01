function timerdefine(_base, _reduce, _ai){
	var _result = (_base * 60) - (((_reduce * 60) / 20) * 20)
	return(_result)
}

function timerset(_interval, _range, _mult){
	var _result = _interval + (irandom_range(-_range, _range) * _mult)
	return(_result)
}