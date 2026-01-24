class_name Boomerang
extends Projectile

signal returned

@export var max_distance: float = 96.0
@export var travel_time: float = 0.6 # total out + back

var direction: Vector2 = Vector2.ZERO
var start_position: Vector2 = Vector2.ZERO
var time: float = 0.0

func impulse(p_direction: Vector2) -> void:
	direction = p_direction.normalized()
	start_position = global_position
	time = 0.0

func _process(delta: float) -> void:
	time += delta
	var u: float = (time / travel_time) * 2.0 # 0 → 2

	if u >= 2.0:
		returned.emit()
		queue_free()
		return

	# Quadratic position factor (parabola)
	var factor: float = -pow(u - 1.0, 2.0) + 1.0

	global_position = start_position + direction * (factor * max_distance)
