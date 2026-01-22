class_name InventoryManager
extends Node

signal rupees_changed(rupees: int)
signal small_keys_changed(amount: int)

var rupees: int
var small_keys: int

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
