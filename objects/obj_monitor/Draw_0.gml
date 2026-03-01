draw_self()
if (obj_silverroachy.locked){	
	draw_sprite_ext(spr_office_monitor, 1, x, y, 1, 1, 0, struct_get(obj_game.colours, "silverroachy"), drawalpha)
}else{
	draw_sprite_ext(spr_office_monitor, 1, x, y, 1, 1, 0, c_white, drawalpha)
}