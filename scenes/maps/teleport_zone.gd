class_name TeleportZone
extends Area2D

signal player_entered(room_id: String, tp_coordinates: Vector2)

@export var room_id: String
@export var tp_coordinates: Vector2

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_entered.emit(room_id, tp_coordinates)
