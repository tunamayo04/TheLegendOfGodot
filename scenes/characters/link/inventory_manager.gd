class_name InventoryManager
extends Node

enum KeyItems {
	WOODEN_SWORD,
	COMPASS,
	MAP,
	TRIFORCE_PIECE
}

signal rupees_changed(rupees: int)
signal small_keys_changed(amount: int)
signal key_item_picked_up(item: KeyItems)

var rupees: int
var small_keys: int
var items: Dictionary[KeyItems, bool] = {
	KeyItems.WOODEN_SWORD: false,
	KeyItems.COMPASS: false,
	KeyItems.MAP: false,
}

func set_rupees(amount: int) -> void:
	rupees = amount
	rupees_changed.emit(rupees)
	
func add_rupees(amount: int) -> void:
	rupees += amount
	rupees_changed.emit(rupees)

func set_small_keys(amount: int) -> void:
	small_keys += amount
	small_keys_changed.emit(small_keys)
	
func add_small_key() -> void:
	small_keys += 1
	small_keys_changed.emit(small_keys)
	
func remove_small_key() -> void:
	small_keys -= 1
	small_keys_changed.emit(small_keys)

func pickup_key_item(item: KeyItems) -> void:
	items[item] = true
	key_item_picked_up.emit(item)
