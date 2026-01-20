class_name AreaManager
extends Node

@export var audio_player: AudioStreamPlayer2D
var current_location: Node
var player: Player
var can_change_area: bool = true

const AREAS: Dictionary = {
	"overworld": preload("uid://cxyu4dl8e2mrf"),
	"cave": preload("uid://dyalejd5tawuc")
}

func _ready() -> void:
	connect_teleport_zones()

func change_location(room_id: String, new_position: Vector2) -> void:
	var root: Node = get_tree().current_scene
	
	player.movement_component.can_move = false
	
	audio_player.play()
	await audio_player.finished

	# Remove and free the old map
	root.remove_child(current_location)
	current_location.queue_free()

	# Instance the new map
	var new_map: Node = AREAS[room_id].instantiate()
	root.add_child(new_map)
	root.move_child(new_map, 0)

	# Update reference
	current_location = new_map
	player.position = new_position * Global.GLOBAL_SCALE
	
	connect_teleport_zones()
	player.connect_collectibles()
	
	player.movement_component.can_move = true

func connect_teleport_zones() -> void:
	for teleport_zone: TeleportZone in get_tree().get_nodes_in_group("teleport_zones"):
		teleport_zone.player_entered.connect(teleport_zone_entered)

func teleport_zone_entered(room_id: String, tp_coordinates: Vector2) -> void:
	change_location(room_id, tp_coordinates)
