class_name MovementComponent
extends Node

@export var walk_speed: float = 400.0

var sprite: AnimatedSprite2D
var body: CharacterBody2D

var moving_direction: Vector2 = Vector2.ZERO
var facing_direction: Vector2 = Vector2.DOWN
var can_move: bool = true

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

func physics_process(_delta: float) -> void:
	if not can_move:
		return

	handle_input()
	body.velocity = moving_direction * walk_speed
	body.move_and_slide()
