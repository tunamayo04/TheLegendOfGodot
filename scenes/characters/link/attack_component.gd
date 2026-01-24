class_name AttackComponent
extends Node

signal item_equipped_a(key: String)
signal item_equipped_b(key: String)

@onready var item_lookup_table: Dictionary = {
	"wooden_sword": preload("uid://cqhvgifucvv6f")
}

@export var sword_beam: PackedScene
@export var sword_beam_speed: float = 400.0
var can_use_sword_beam: bool = true

var item_a: PackedScene = null
var item_b: PackedScene = null

var movement_component: MovementComponent
var sprite: AnimatedSprite2D

func _process(_delta: float) -> void:
	handle_input()

func handle_input() -> void:
	if Input.is_action_just_pressed("attack") and item_a != null:
		use_item(item_a)

func equip_item_a(item: String) -> void:
	item_a = item_lookup_table.get(item)
	item_equipped_a.emit(item)
	
func equip_item_b(item: String) -> void:
	item_b = item_lookup_table.get(item)
	item_equipped_b.emit(item)

func use_item(item: PackedScene) -> void:
	if not $AttackCooldown.is_stopped():
		return
		
	$AttackCooldown.start()
	movement_component.can_move = false
	var starting_animation: StringName = sprite.animation

	var weapon: Node2D = item.instantiate()

	var extend_offset: Vector2 = Vector2.ZERO
	var retract_offset: Vector2 = Vector2.ZERO
	match movement_component.facing_direction:
		Vector2.DOWN:
			extend_offset = Vector2(0.3, 3)
			retract_offset = Vector2(0, -2)
			weapon.rotation_degrees = 180
			sprite.play("use_down")
		Vector2.UP:
			extend_offset = Vector2(-0.5, -3)
			retract_offset = Vector2(0, 2)
			sprite.play("use_up")
		Vector2.RIGHT:
			extend_offset = Vector2(3, 0.5)
			retract_offset = Vector2(-2, 0)
			weapon.rotation_degrees = 90
			sprite.play("use_sideways")
		Vector2.LEFT:
			extend_offset = Vector2(-3, 0.25)
			retract_offset = Vector2(2, 0)
			weapon.rotation_degrees = 270
			sprite.play("use_sideways")

	extend_offset *= Global.GLOBAL_SCALE
	retract_offset *= Global.GLOBAL_SCALE

	weapon.position += extend_offset
	add_child(weapon)

	$AttackSoundPlayer.play()
	
	# Sword beam
	if can_use_sword_beam:
		if $SwordBeamCooldown.is_stopped():
			var beam: Projectile = sword_beam.instantiate()
			beam.global_position = weapon.global_position
			beam.global_rotation = weapon.global_rotation
			get_tree().current_scene.add_child(beam)
			beam.impulse(movement_component.facing_direction * sword_beam_speed)
			$SwordBeamCooldown.start()

	await get_tree().create_timer(0.2).timeout

	var tween: Tween = create_tween()
	tween.tween_property(weapon, "position", weapon.position + retract_offset, 0.1)
	tween.tween_callback(func() -> void:
		weapon.queue_free()
		sprite.play(starting_animation)
		movement_component.can_move = true
	)
