class_name Gel
extends Enemy

@export var speed: float

var direction: Vector2

func _ready() -> void:
	super._ready()
	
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
