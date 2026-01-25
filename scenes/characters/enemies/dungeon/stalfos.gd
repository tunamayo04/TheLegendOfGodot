class_name Aquamentus
extends Enemy

@export var speed: float

var direction: Vector2

func _ready() -> void:
	super._ready()
	
	$FlipTimer.timeout.connect(flip_sprite)
	$ChangeDirectionTimer.timeout.connect(change_direction)
	
	change_direction()

func _physics_process(delta: float) -> void:
	if not is_navigating or is_dead:
		return

	velocity = direction * speed

	move_and_slide()

func change_direction() -> void:
	direction = Global.CARDINAL_DIRECTIONS.pick_random()
	
	$ChangeDirectionTimer.start(randf_range(1, 3))
	is_navigating = true

func flip_sprite() -> void:
	$AnimatedSprite2D.flip_h = not $AnimatedSprite2D.flip_h
