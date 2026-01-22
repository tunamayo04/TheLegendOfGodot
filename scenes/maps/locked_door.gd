extends Node2D

@export var tileMap: TileMapLayer
@export var doorCoordinates: Vector2i
@export var connectedDoorCoordinates: Vector2i

var inventory_manager: InventoryManager

func _ready() -> void:
	inventory_manager = get_tree().get_first_node_in_group("player").inventory_manager

func _on_body_entered(_body: Node2D) -> void:	
	if inventory_manager.small_keys > 0:
		$CollisionShape2D.set_deferred("disabled", true)
		$DoorOpeningSoundPlayer.play()
		
		$DoorOpeningSoundPlayer.finished.connect(open_door)

func open_door() -> void:
	for x: int in range(0, 2):
		for y: int in range(0, 2):
			var shifted_coordinates: Vector2i = doorCoordinates + Vector2i(x, y)
			var atlas_coords: Vector2i = tileMap.get_cell_atlas_coords(shifted_coordinates) - Vector2i(4, 0)
			tileMap.set_cell(shifted_coordinates, 0, atlas_coords)
			
			var shifted_connected_coordinates: Vector2i = connectedDoorCoordinates + Vector2i(x, y)
			var atlas_connected_coords: Vector2i = tileMap.get_cell_atlas_coords(shifted_connected_coordinates) - Vector2i(4, 0)
			tileMap.set_cell(shifted_connected_coordinates, 0, atlas_connected_coords)

	inventory_manager.remove_small_key()
