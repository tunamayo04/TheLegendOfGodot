class_name Projectile
extends Node2D

var movement_vector: Vector2 = Vector2.ZERO

func _ready() -> void:
	$Sprite2D.play()

func impulse(impulsion: Vector2) -> void:
		movement_vector = impulsion
	
func _process(delta: float) -> void:
	global_position += movement_vector * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
