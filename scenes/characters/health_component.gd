class_name HealthComponent
extends Node

signal health_changed(new_health: float, new_max_health: float)
signal health_depleted

@export var hurt_sound: AudioStream
@export var death_sound: AudioStream
@export var max_health: float
@onready var current_health: float = max_health

var is_dead: bool = false

func _ready() -> void:
	if hurt_sound != null:
		$HurtSoundPlayer.stream = hurt_sound
	if death_sound != null:
		$DeathSoundPlayer.stream = death_sound

func disable() -> void:
	$CollisionShape2D.set_deferred("disabled", true)
	
func enable() -> void:
	$CollisionShape2D.set_deferred("disabled", false)

func damage(amount: float) -> void:
	if (amount > 0):
		$HurtSoundPlayer.play()
	
	current_health = min(max(current_health - amount, 0), max_health)
	health_changed.emit(current_health, max_health)
	
	if (current_health <= 0):
		health_depleted.emit()
		$DeathSoundPlayer.play()
		is_dead = true

func add_max_health(amount: float) -> void:
	max_health += amount
	current_health = max_health
	health_changed.emit(current_health, max_health)

func replete_health() -> void:
	current_health = max_health
	health_changed.emit(current_health, max_health)
	
func set_health(amount: float) -> void:
	current_health = max(min(0, amount), max_health)
	health_changed.emit(current_health, max_health)

func _on_area_entered(area: Area2D) -> void:
	if area is HitBox and not is_dead:
		damage(area.damage)
		
func _on_body_entered(body: Node2D) -> void:
	if body is HitBox and not is_dead:
		damage(body.damage)
