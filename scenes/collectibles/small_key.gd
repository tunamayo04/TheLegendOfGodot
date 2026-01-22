class_name SmallKeyCollectible
extends Collectible

signal picked_up()

func small_key_pick_up(body: Node2D) -> void:
	$Sprite2D.visible = false
	$PickupSoundPlayer.finished.connect(queue_free)
	
	picked_up.emit()
