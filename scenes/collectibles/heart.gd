class_name HeartCollectible
extends Collectible

signal picked_up

func heart_pick_up(body: Node2D) -> void:
	$Sprite2D.visible = false
	$PickupSoundPlayer.finished.connect(queue_free)
	
	picked_up.emit()
