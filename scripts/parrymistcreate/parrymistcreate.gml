// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function parrymistcreate(_x, _y, _colour, _amount){
	repeat(_amount){
		var _cx = irandom_range(-10, 10)
		var _cy = irandom_range(-10, 10)
		var _hue = struct_get(obj_game.colours, _colour)
		with (instance_create_layer(_x + _cx, _y + _cy, "speed", obj_parrymist)){
			image_blend = _hue
		}
	}
}