image_speed = 0
image_index = imageid

myai = struct_get(obj_game.AIs, character)

mycolour = struct_get(obj_game.colours, character)

ini_open("lang.txt")
name = ini_read_string("names", character, "Oops")
desc = ini_read_string("descs", character, "Didn't load right")
deadsin = ini_read_string("sins", character, "Didn't load right")
ini_close()

cooldown = 0