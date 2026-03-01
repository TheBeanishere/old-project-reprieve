// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function gamespeedchange(_kt, _ki){
	if (_kt > ((_ki/5)*4)){
		global.gamespeed += 0.15
	}
	if (_kt <= (_ki/2)){
		global.gamespeed -= 0.15
	}
}