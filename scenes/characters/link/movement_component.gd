class_name MovementComponent
extends Node

@export var walk_speed: float = 400.0
@export var knockback_strength: float
@export var knockback_decay: float = 200
var sprite: AnimatedSprite2D
var body: CharacterBody2D

var moving_direction: Vector2 = Vector2.ZERO
var facing_direction: Vector2 = Vector2.DOWN
var can_move: bool = true
var knockback_velocity: Vector2 = Vector2.ZERO

func handle_input() -> void:
	if Input.is_action_pressed("walk_down"):
		set_move(Vector2.DOWN, "walk_down")
	elif Input.is_action_pressed("walk_up"):
		set_move(Vector2.UP, "walk_up")
	elif Input.is_action_pressed("walk_left"):
		set_move(Vector2.LEFT, "walk_sideways", true)
	elif Input.is_action_pressed("walk_right"):
		set_move(Vector2.RIGHT, "walk_sideways", false)
	else:
		sprite.stop()
		moving_direction = Vector2.ZERO

	if moving_direction != Vector2.ZERO:
		facing_direction = moving_direction

func set_move(dir: Vector2, anim: String, flip: bool = false) -> void:
	moving_direction = dir
	sprite.flip_h = flip
	sprite.play(anim)

func physics_process(delta: float) -> void:
	if not can_move:
		return

	handle_input()
	
	var base_velocity: Vector2 = moving_direction * walk_speed
	body.velocity = base_velocity + knockback_velocity
	knockback_velocity = knockback_velocity.move_toward(Vector2.ZERO, knockback_decay * delta)
	
	body.move_and_slide()

func hurt_pushback(enemy: Node2D) -> void:
	if enemy is HitBox:
		var pushback_direction: Vector2 = get_opposite_cardinal_direction(body.global_position, enemy.global_position)
		print_debug(pushback_direction)
		knockback_velocity = pushback_direction * knockback_strength * 10

func get_opposite_cardinal_direction(from_a: Vector2, to_b: Vector2) -> Vector2:
	var direction: Vector2 = from_a - to_b
	var abs_x: float = abs(direction.x)
	var abs_y: float = abs(direction.y)

	if abs_x > abs_y:
		return Vector2(sign(direction.x), 0.0)
	else:
		return Vector2(0.0, sign(direction.y))
