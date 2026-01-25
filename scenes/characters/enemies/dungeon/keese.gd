class_name Keese
extends Enemy

@export var speed: float

var direction: Vector2

func _ready() -> void:
	super._ready()

	$ChangeDirectionTimer.timeout.connect(change_direction)
	$AnimatedSprite2D.play("default")
	
	change_direction()
	
func _physics_process(delta: float) -> void:
	if not is_navigating or is_dead:
		return

	velocity = direction * speed

	move_and_slide()

func change_direction() -> void:
	direction = Global.ALL_DIRECTIONS.pick_random()

	is_navigating = true
	$ChangeDirectionTimer.start(randf_range(1, 3))
