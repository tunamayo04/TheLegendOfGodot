class_name HudCharacter
extends Sprite2D

@export var x: AtlasTexture
@export var zero: AtlasTexture
@export var one: AtlasTexture
@export var two: AtlasTexture
@export var three: AtlasTexture
@export var four: AtlasTexture
@export var five: AtlasTexture
@export var six: AtlasTexture
@export var seven: AtlasTexture
@export var eight: AtlasTexture
@export var nine: AtlasTexture
@export var none: AtlasTexture

@onready var char_dict: Dictionary = {
	"x": x,
	'0': zero,
	"1": one,
	"2": two,
	"3": three,
	"4": four,
	"5": five,
	"6": six,
	"7": seven,
	"8": eight,
	"9": nine,
	" ": none
}
