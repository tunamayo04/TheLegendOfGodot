class_name HudItem
extends Sprite2D

@export var none: AtlasTexture
@export var wooden_sword: AtlasTexture

@onready var item_dict: Dictionary = {
	"none": none,
	"wooden_sword": wooden_sword
}

func set_item(item: String) -> void:
	texture = item_dict.get(item, "none")
