class_name FlickerSprite
extends AnimatedSprite2D

@export var in_palette: PackedColorArray
@export var out_palettes: Array[PackedColorArray]
@export var palette_switch_interval: float = 0.1

var flicker_enabled: bool = false
var current_palette_index: int = 0
var palette_time: float = 0.0
var sprite_material: ShaderMaterial

func _ready() -> void:
	sprite_material = material as ShaderMaterial
	sprite_material = sprite_material.duplicate()
	material = sprite_material

func _process(delta: float) -> void:
	if flicker_enabled:
		palette_time += delta
		if palette_time >= palette_switch_interval:
			palette_time = 0.0
			current_palette_index = (current_palette_index + 1) % out_palettes.size()
			sprite_material.set_shader_parameter("output_palette_array", out_palettes[current_palette_index])

func enable_flicker() -> void:
	flicker_enabled = true
	sprite_material.set_shader_parameter("input_palette_array", in_palette)

func disable_flicker() -> void:
	flicker_enabled = false
	sprite_material.set_shader_parameter("input_palette_array", null)
	sprite_material.set_shader_parameter("output_palette_array", null)
