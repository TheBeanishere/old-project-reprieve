mymodifier = obj_game.randmodifier
image_speed = 0
title = struct_get(obj_game.modifiers[mymodifier], "name")
image_index = struct_get(obj_game.modifiers[mymodifier], "icon")
ini_open("lang.txt")
name = ini_read_string("modifiers", title, "FUCK")
desc = ini_read_string("modifiersdescriptions", title, "FUCK")
ini_close()
gamescore = struct_get(obj_game.modifiers[mymodifier], "score")
colour = struct_get(obj_game.modifiers[mymodifier], "colour")
image_xscale = 0.2
image_yscale = 0.2
image_angle = 359
chose = false
flash = 0