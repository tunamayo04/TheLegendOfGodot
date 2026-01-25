class_name Stalfos
extends Enemy

@export var speed: float
@export var projectile: PackedScene
@export var projectile_speed: float

var direction: Vector2

func _ready() -> void:
	super._ready()
	
	$ChangeDirectionTimer.timeout.connect(change_direction)
	
	$ProjectileTimer.start(randf_range(1, 5))
	$ProjectileTimer.timeout.connect(shoot_fireballs)
	$AnimatedSprite2D.play("default")
	
	change_direction()

func _physics_process(delta: float) -> void:
	if not is_navigating or is_dead:
		return

	velocity = direction * speed

	move_and_slide()

func change_direction() -> void:
	direction = [Vector2.LEFT, Vector2.RIGHT].pick_random()
	
	$ChangeDirectionTimer.start(randf_range(1, 3))
	is_navigating = true
	
func shoot_fireballs() -> void:
	var fireballs: Array[Projectile] = [projectile.instantiate(), projectile.instantiate(), projectile.instantiate()]
	var directions: Array[Vector2] = [
		Vector2.LEFT,
		(Vector2.LEFT + Vector2.UP * 0.3).normalized(),
		(Vector2.LEFT + Vector2.DOWN * 0.3).normalized()
	]

	for i: int in range(len(fireballs)):
		fireballs[i].global_position = $ProjectileOrigin.global_position
		get_tree().current_scene.add_child(fireballs[i])
		
		var direction: Vector2 = directions[i]
		fireballs[i].impulse(direction * projectile_speed)
	
	$ProjectileTimer.start(randf_range(1, 5))
