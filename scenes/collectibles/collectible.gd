class_name Collectible
extends Node

signal player_picked_up(item: Collectible)

@export var type: String
@export var is_key_item: bool
@export var pickup_sound: AudioStream

func _ready() -> void:
	$PickupSoundPlayer.stream = pickup_sound

func _on_body_entered(body: Node2D) -> void:
	if is_key_item:
		$KeyItemSoundPlayer.play()
		
	$PickupSoundPlayer.play()
	player_picked_up.emit(self)
