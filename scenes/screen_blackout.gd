extends Node2D

@export var player: Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#player.triforce_picked_up.connect(blackout)


func blackout() -> void:
	var left_box: ColorRect = ColorRect.new()
	var right_box: ColorRect = ColorRect.new()
	
# Add to scene (preferably under a CanvasLayer for screen-space)
	add_child(left_box)
	add_child(right_box)

	# Make them fullscreen-height, half-width
	var screen_size: Vector2 = get_viewport_rect().size

	left_box.color = Color.BLACK
	right_box.color = Color.BLACK

	left_box.size = Vector2(screen_size.x * 0.5, screen_size.y)
	right_box.size = Vector2(screen_size.x * 0.5, screen_size.y)

	left_box.position = Vector2(0.0, 0.0)
	right_box.position = Vector2(screen_size.x * 0.5, 0.0)

	# Start scaled to zero width
	left_box.scale = Vector2(0.0, 1.0)
	right_box.scale = Vector2(0.0, 1.0)

	# Set pivot so they scale inward
	left_box.pivot_offset = Vector2(0.0, screen_size.y * 0.5)
	right_box.pivot_offset = Vector2(screen_size.x * 0.5, screen_size.y * 0.5)

	# Animate
	var tween_left: Tween = create_tween()
	tween_left.tween_property(left_box, "scale", Vector2(1.0, 1.0), 1.0)

	var tween_right: Tween = create_tween()
	tween_right.tween_property(right_box, "scale", Vector2(1.0, 1.0), 1.0)
