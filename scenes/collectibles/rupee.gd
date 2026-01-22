class_name RupeeCollectible
extends Collectible

signal picked_up(value: int)

@export var value: int

func rupee_pick_up(body: Node2D) -> void:
	$Sprite2D.visible = false
	$PickupSoundPlayer.finished.connect(queue_free)
	
	picked_up.emit(value)
