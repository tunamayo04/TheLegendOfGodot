class_name KeyItemCollectible
extends Collectible

signal picked_up(item: Collectible)

@export var item_name: String

func key_item_pick_up(body: Node2D) -> void:
	$KeyItemSoundPlayer.play()
	picked_up.emit(self)
