if (collision_point(mouse_x, mouse_y, self, false, false)){
	var _mx1 = mouse_x-4
	_mx1 = clamp(_mx1, 0, room_width-484)
	var _mx2 = mouse_x
	_mx2 = clamp(_mx2, 4, room_width-480)
	var _mx3 = mouse_x+484
	_mx3 = clamp(_mx3, 484, room_width)
	var _mx4 = mouse_x+480
	_mx4 = clamp(_mx4, 4, room_width-4)
	var _mx5 = mouse_x+4
	_mx5 = clamp(_mx5, 8, room_width-480)
	draw_rectangle(_mx1, mouse_y-4, _mx3, mouse_y + 484, false)
	draw_set_colour(c_black)
	draw_rectangle(_mx2, mouse_y, _mx4, mouse_y + 480, false)
	var _sh = string_height(deadsin)
	draw_set_colour(mycolour)
	draw_text(_mx5, mouse_y+4, deadsin)
	draw_reset()
	draw_text_ext(_mx5, mouse_y+4+_sh, desc, 42, 470)
}