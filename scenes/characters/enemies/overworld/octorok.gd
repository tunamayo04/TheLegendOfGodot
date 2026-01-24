class_name Octorok
extends Enemy

@export var rock_projectile: PackedScene
@export var projectile_speed: float = 400.0

var shot_projectile: Projectile
	
func _ready() -> void:
	super._ready()
	$ProjectileTimer.wait_time = randf_range(3, 6)

func shoot_projectile() -> void:
	shot_projectile = rock_projectile.instantiate()
	shot_projectile.global_position = $ProjectileOrigin.global_position
	shot_projectile.global_rotation = global_rotation
	get_tree().current_scene.add_child(shot_projectile)
	
	shot_projectile.impulse(Vector2.DOWN.rotated(global_rotation) * projectile_speed)
	$ProjectileTimer.wait_time = randf_range(3, 6)
	
func on_death() -> void:
	$ProjectileTimer.stop()


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	$ProjectileTimer.start()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	$ProjectileTimer.stop()
