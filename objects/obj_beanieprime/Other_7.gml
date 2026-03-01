image_speed = 0
image_index = -1
if (sprite_index = spr_beaniePRIME_chop_2){
	spritechangegood(spr_beaniePRIME_prep)
}
if (phase > 0 && phase < 3){
	if (state = "idle"||state = "winded"){
		sprite_index = spr_beaniePRIME_idle
	}
	if (state = "stun"){
		spritechangegood(spr_beaniePRIME_parried)
	}
	if (state = "attack"){
		spritechangegood(spr_beaniePRIME_land)
		state = "idle"
		hit = false
		statetime = 45
	}
	if (state = "combo"){
		if (comboattackprog < 3){
			if (xdes = 800){
				xdes = choose(400, 1200)
			}else if (xdes = 400){
				xdes = choose(1200, 800)
			}else if (xdes = 1200){
				xdes = choose(800, 400)
			}
			var _tick = 0
			var _xdiff = sign(x - xdes)
			repeat(4){
				instance_create_layer(x + (50 * (_xdiff*_tick)), y, "room", obj_beanieprime_afterimage)
				_tick += 1
			}
			x = xdes
			var _doableattacks = ["chop", "kick", "punch"]
			var _attk = array_get(_doableattacks, irandom_range(0, array_length(_doableattacks)-1))
			if (comboattackprog = 2){
				_attk = "highkick"
			}
			var _atkinfo = struct_get(attacks, _attk)
			sprite = struct_get(_atkinfo, "sprite")
			damage = struct_get(_atkinfo, "damage")
			parrystart = struct_get(_atkinfo, "parrystart")
			parryend = struct_get(_atkinfo, "parryend")
			hurtframe = struct_get(_atkinfo, "hurtframe")
			parrydmg = struct_get(_atkinfo, "parrydmg")
			spritechangegood(sprite)
			damagetar = mouse_x
			hit = false
			comboattackprog += 1
		}else{
			spritechangegood(spr_beaniePRIME_land)
			state = "idle"
			hit = false
			statetime = 45
		}
	}
	if (state = "dodge"){
		spritechangegood(spr_beaniePRIME_land)
		image_xscale = 1
		x = xdes
		state = "idle"
		statetime = 30
	}
}