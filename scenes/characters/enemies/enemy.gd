class_name Enemy
extends CharacterBody2D

enum DropCategory {
	A, B, C, D, X
}

signal death

@export var enemy_name: String
@export var drop_category: DropCategory
@export var forced_drop: PackedScene
@export var flicker_sprite: FlickerSprite

var is_dead: bool = false
var is_navigating: bool = false

var one_rupee_scene: PackedScene = preload("uid://sfrfsh5ckvpy")
var five_rupee_scene: PackedScene = preload("uid://dcydho7y88j37")
var heart: PackedScene = preload("uid://c2khd02kgpl7q")
var drop_list: Dictionary = {
	DropCategory.A: [one_rupee_scene, heart, one_rupee_scene, five_rupee_scene, one_rupee_scene,
		heart, heart, one_rupee_scene, one_rupee_scene, heart],
	DropCategory.B: [heart, one_rupee_scene, heart, one_rupee_scene, heart, heart,
					 one_rupee_scene, heart, heart, heart],
	DropCategory.C: [one_rupee_scene, heart, one_rupee_scene, five_rupee_scene, heart,
					 heart, one_rupee_scene, one_rupee_scene, one_rupee_scene, five_rupee_scene]
}

func _ready() -> void:
	$AnimatedSprite2D.play("default")
	$FlickerTimer.timeout.connect(flicker_sprite.disable_flicker)

func _on_health_component_health_depleted() -> void:
	is_dead = true
	item_drop()
	death.emit()
	global_rotation = 0
	$HitBox.queue_free()
	$HealthComponent.disable()
	$AnimatedSprite2D.play("death")
	$AnimatedSprite2D.connect("animation_finished", queue_free)

func item_drop() -> void:
	var kill_count: int = GameManager.increase_and_retrieve_kill_count() - 1
	
	if drop_category == DropCategory.X and forced_drop == null:
		return
	
	var drop: PackedScene
	if forced_drop != null:
		drop = forced_drop
	else:
		if drop_category == DropCategory.X:
			return
		else:
			drop = drop_list.get(drop_category)[kill_count]
	
	var drop_instance: Collectible = drop.instantiate()
	drop_instance.global_position = global_position
	get_tree().current_scene.add_child(drop_instance)
	
func start_flicker(area: Area2D) -> void:
	if area is HitBox:
		$FlickerTimer.start(0.4)
		flicker_sprite.enable_flicker()
