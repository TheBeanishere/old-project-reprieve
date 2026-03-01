// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function killscreen(_name, _advice, _colour, _sprite, _room){
	global.deathculprit = _name
	global.deathadvice = _advice
	global.deathcolour = struct_get(obj_game.colours, _colour)
	global.deathsprite = _sprite
	room_goto(_room)
}