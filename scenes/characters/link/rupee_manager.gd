class_name RupeeManager
extends Node

signal rupees_changed(rupees: int)

var rupees: int

func set_rupees(count: int) -> void:
	rupees = count
	rupees_changed.emit(rupees)
	
func add_rupees(amount: int) -> void:
	rupees += amount
	rupees_changed.emit(rupees)
