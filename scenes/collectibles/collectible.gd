class_name Collectible
extends Node

signal key_item_picked_up(item: Collectible)
signal rupee_picked_up(value: int)

@export var type: String
@export var is_key_item: bool
@export var pickup_sound: AudioStream
@export var value: int

func _ready() -> void:
	$PickupSoundPlayer.stream = pickup_sound
	$Sprite2D.play()

func _on_body_entered(body: Node2D) -> void:
	$PickupSoundPlayer.play()
	
	if is_key_item:
		$KeyItemSoundPlayer.play()
		key_item_picked_up.emit(self)
	else:
		$Sprite2D.visible = false
		rupee_picked_up.emit(value)
		$PickupSoundPlayer.finished.connect(queue_free)
