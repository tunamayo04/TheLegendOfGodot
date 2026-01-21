class_name Enemy
extends Node2D

signal death

@export var enemy_name: String

func _ready() -> void:
	$AnimatedSprite2D.play("default")

func _on_health_component_health_depleted() -> void:
	death.emit()
	global_rotation = 0
	$HitBox.queue_free()
	$HealthComponent.disable()
	$AnimatedSprite2D.play("death")
	$AnimatedSprite2D.connect("animation_finished", queue_free)
