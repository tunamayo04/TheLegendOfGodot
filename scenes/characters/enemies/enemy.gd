class_name Enemy
extends Node2D

enum DropCategory {
	A, B, C, D, X
}

signal death

@export var enemy_name: String
@export var drop_category: DropCategory

var one_rupee_scene: PackedScene = preload("uid://sfrfsh5ckvpy")
var five_rupee_scene: PackedScene = preload("uid://dcydho7y88j37")
var heart: PackedScene = preload("uid://c2khd02kgpl7q")
var drop_list: Dictionary = {
	DropCategory.A: [one_rupee_scene, heart, one_rupee_scene, five_rupee_scene, one_rupee_scene,
		heart, heart, one_rupee_scene, one_rupee_scene, heart],
}

func _ready() -> void:
	$AnimatedSprite2D.play("default")

func _on_health_component_health_depleted() -> void:
	item_drop()
	death.emit()
	global_rotation = 0
	$HitBox.queue_free()
	$HealthComponent.disable()
	$AnimatedSprite2D.play("death")
	$AnimatedSprite2D.connect("animation_finished", queue_free)

func item_drop() -> void:
	var kill_count: int = GameManager.increase_and_retrieve_kill_count()
	var drop: PackedScene = drop_list.get(drop_category)[kill_count]
	
	var drop_instance: Collectible = drop.instantiate()
	drop_instance.global_position = global_position
	get_tree().current_scene.add_child(drop_instance)
