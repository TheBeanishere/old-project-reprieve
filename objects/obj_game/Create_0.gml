window_set_fullscreen(false)

randomise()

font_add_enable_aa(false)
global.font = font_add("VCRfont.ttf", 36, false, false, 32, 128)
font_add_enable_aa(false)
draw_set_font(global.font)

lapfont = font_add_sprite_ext(spr_laptext, "L1234567890", true, 0)
lapalpha = 1

scrolloffset = 0

global.beaniedead = false
global.beanieboss = false
global.beaniebossphase = 1

global.zanyhp = 100

modifiercamxpos = 0

boottype = 0
boottime = 1
bootblack = 1

global.laps = 1
global.gamespeed = 1
global.rock = false
global.gun = false
global.gunammocap = 6
global.gunammo = global.gunammocap
global.cam = 1
global.camflipped = false

global.scores = [0, 100, 4000, 8500, 40000]
global.animscores = []
animscoretime = 75
scoreprog = 0
finalscoreprog = -1
finalscorefade = 1
finalranking = 0
modifyprog = 0
modifytime = 30

camxpos = 150
cam_h = 720
cam_w = 1280

shake = 0
global.hitpause = 0

global.deathculprit = ""
global.deathadvice = ""
global.deathcolour = 0
global.deathsprite = spr_death_analog

modifierflash = 1
modifierschose = 0
AIs = {
	"whim" : 20,
	"n" : 20,
	"twoany" : 20,
	"wanton" : 20,
	"pompous" : 20,
	"creep" : 20,
	"rancor" : 20,
	"stitchwork" : 20,
	"conceit" : 20,
	"qualm" : 20,
	"reap" : 20,
	"caustic" : 20,
	"dozer" : 20,
	"travis" : 20,
	"blackened" : 20,
	"silverroachy" : 20
}
colours = {
	"whim" : #ff0000,
	"n" : #2a4786,
	"twoany" : #096FC8,
	"wanton" : #62317a,
	"pompous" : #ffd620,
	"creep" : #ff5e20,
	"rancor" : #517b9c,
	"stitchwork" : #89340e,
	"conceit" : #8bae39,
	"qualm" : #25ff9f,
	"reap" : #FFFFFF,
	"caustic" : #777777,
	"blackened" : #323232,
	"intent" : #FFEEC6,
	"shelter" : #1D5EA9,
	"overgrowth" : #EF73D5,
	"grudge" : #8C150F,
	"grovel" : #8AE07A,
	"waste" : #A92EC6,
	//cameo
	"dozer" : #FFDD00,
	"travis" : #33AAEE,
	"silverroachy" : #2CE42C,
}
modifiers = []
global.scoregain = 0
modifierpool = [
	// whim
	0,
	// whim1
	1,
	// whim2
	2,
	// n
	3,
	// n1
	4,
	// twoany
	5,
	// twoany1
	6,
	// twoany2
	7,
	// wanton
	8,
	// wanton1
	9,
	// wanton2
	10,
	// pompous
	11,
	// pompous1
	12,
	// creep
	13,
	// creep1
	14,
	// rancor
	15,
	// rancor1
	16,
	// rancor2
	17,
	// stitchwork
	18,
	// stitchwork1
	19,
	// stitchwork2
	20,
	// conceit
	21,
	// conceit1
	22,
	// conceit2
	23,
	// qualm
	24,
	// qualm1
	25,
	// qualm2
	26,
	// reap
	27,
	// reap1
	28,
	// reap2
	29,
	// caustic
	30,
	// caustic1
	31,
	// caustic2
	32,
	// travis
	33,
	// travis1
	34,
	// travis2
	35,
	// blackened
	36,
	// blackened1
	37,
	// blackened2
	38,
	// dozer
	39,
	// dozer1
	40,
	// dozer2
	41,
	// silverroachy
	42,
	// silverroachy1
	43,
	// silverroachy2
	44
]
randmodifier = 0
scr_resetmodifiers()