class_name Collectible
extends Node

@export var pickup_sound: AudioStream

func _ready() -> void:
	$PickupSoundPlayer.stream = pickup_sound
	$Sprite2D.play()

func _on_body_entered(body: Node2D) -> void:
	$PickupSoundPlayer.play()
	$CollisionShape2D.set_deferred("disabled", true)
