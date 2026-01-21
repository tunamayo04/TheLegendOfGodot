class_name PatrolRoute
extends Path2D

@export var enemy: PackedScene
@export var speed: float
@export var starting_rotation: float

var can_move: bool = true

func _ready() -> void:
	var enemy_instance: Enemy = enemy.instantiate()
	enemy_instance.rotation_degrees = starting_rotation
	$PathFollow2D.add_child(enemy_instance)
	
	enemy_instance.death.connect(func() -> void: 
		can_move = false
	)

func _process(delta: float) -> void:
	if can_move:
		$PathFollow2D.progress_ratio += speed * delta
