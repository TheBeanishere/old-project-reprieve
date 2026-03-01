phase = 0
spawntimer = 120
monologuetime = 1902-30
killflesh = 330

damagetar = 0

deathphase = 0

deathboomtimer = 50
deathtimer = 282
deathspeechtimer = 210
deathdelay = 150

staminawinded = 180
staminadelay = staminawinded
staminamax = 12
stamina = staminamax

sprite = spr_beaniePRIME_blast
damage = 0
parrystart = 0
parryend = 0
hurtframe = 0
parrydmg = 0

hit = false

statetime = 1
combometer = 0
combomax = 4

combotype = 0

comboattackprog = 0

parryable = false

costs = {
	"highkick" : 5,
	"chop" : 3,
	"kick" : 2,
	"punch" : 1
}

attacks = {
	"highkick" : {
		"sprite" : spr_beaniePRIME_highkick,
		"damage" : 40,
		"parrystart" : 4,
		"parryend" : 7,
		"hurtframe" : 8,
		"parrydmg" : 17
	},
	"punch" : {
		"sprite" : spr_beaniePRIME_punch,
		"damage" : 15,
		"parrystart" : 1,
		"parryend" : 4,
		"hurtframe" : 5,
		"parrydmg" : 6
	},
	"kick" : {
		"sprite" : spr_beaniePRIME_kick,
		"damage" : 25,
		"parrystart" : 2,
		"parryend" : 5,
		"hurtframe" : 6,
		"parrydmg" : 9
	},
	"chop" : {
		"sprite" : spr_beaniePRIME_chop,
		"damage" : 30,
		"parrystart" : 1,
		"parryend" : 4,
		"hurtframe" : 5,
		"parrydmg" : 11
	},
	"beanieblast" : {
		"sprite" : spr_beaniePRIME_blast,
		"damage" : 50,
		"parrystart" : 3,
		"parryend" : 6,
		"hurtframe" : 7,
		"parrydmg" : 15
	}
}

xdes = 800

state = "idle"

states = ["idle", "winded", "attack", "combo", "dodge", "stun"]

hpmax = 200
hp = hpmax

fxtime = 8
tablebreak = false

introphase = 0

vgain = 2
voice = sfx_beanie_jailbreak
audio_play_sound(voice, 1, false, vgain)

if (global.beaniebossphase > 2){
	audio_play_sound(mus_beanieboss_loop, 1, true)
	killflesh = 1
	audio_stop_sound(voice)
}