class_name Goriya
extends Enemy

@export var speed: float
@export var boomerang: PackedScene
@export var boomerang_speed: float = 4

var direction: Vector2
var boomerang_distance: float = 48
var boomerang_instance: Boomerang = null

func _ready() -> void:
	super._ready()
	
	$FlipTimer.timeout.connect(flip_sprite)
	$ChangeDirectionTimer.timeout.connect(change_direction)
	$BoomerangTimer.timeout.connect(throw_boomerang)
	
	change_direction()
	start_boomerang_timer()

func _physics_process(delta: float) -> void:
	if not is_navigating or is_dead:
		return

	if boomerang_instance == null:
		velocity = direction * speed
		move_and_slide()

func throw_boomerang() -> void:
	boomerang_instance = boomerang.instantiate()
	boomerang_instance.global_position = global_position + direction * boomerang_distance
	boomerang_instance.returned.connect(start_boomerang_timer)
	get_tree().current_scene.add_child(boomerang_instance)
	boomerang_instance.impulse(direction)

func change_direction() -> void:
	if is_dead:
		return
		
	direction = Global.CARDINAL_DIRECTIONS.pick_random()
	
	$ChangeDirectionTimer.start(randf_range(1, 3))
	is_navigating = true
	
	if direction == Vector2.UP:
		$AnimatedSprite2D.play("walk_up")
	elif direction == Vector2.DOWN:
		$AnimatedSprite2D.play("walk_down")
	elif direction == Vector2.RIGHT:
		$AnimatedSprite2D.play("walk_sideways")
		$AnimatedSprite2D.flip_h = false
	elif direction == Vector2.LEFT:
		$AnimatedSprite2D.play("walk_sideways")
		$AnimatedSprite2D.flip_h = true

func flip_sprite() -> void:
	if direction != Vector2.LEFT and direction != Vector2.RIGHT:
		$AnimatedSprite2D.flip_h = not $AnimatedSprite2D.flip_h
		
func start_boomerang_timer() -> void:
	$BoomerangTimer.start(randf_range(4, 10))
