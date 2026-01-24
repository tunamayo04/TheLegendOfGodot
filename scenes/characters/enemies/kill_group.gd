extends Node

enum KillGroupType { DROP, DOORS }

const open_atlas_offset: Vector2i = Vector2i(-8, 0)

@export var type: KillGroupType

@export_group("Door kill group settings")
@export var tile_map: TileMapLayer
@export var door_origin: Vector2i

@export_group("Drop kill group settings")
@export var drop: Collectible

var enemies_left: int = 0

func _ready() -> void:
	_setup_drop()
	_register_enemies()

func _setup_drop() -> void:
	if type == KillGroupType.DROP and drop:
		drop.process_mode = Node.PROCESS_MODE_DISABLED
		drop.visible = false

func _register_enemies() -> void:
	for child: Node2D in get_children():
		if child is Enemy:
			enemies_left += 1
			child.death.connect(_on_enemy_killed)

func _on_enemy_killed() -> void:
	enemies_left -= 1
	if enemies_left <= 0:
		_on_group_cleared()

func _on_group_cleared() -> void:
	match type:
		KillGroupType.DROP:
			drop.process_mode = Node.PROCESS_MODE_INHERIT
			drop.visible = true
			$DropSFXPlayer.play()
		KillGroupType.DOORS:
			open_door()

func open_door() -> void:
	for x: int in range(0, 2): 
		for y: int in range(0, 2): 
			var shifted_coordinates: Vector2i = door_origin + Vector2i(x, y) 
			var atlas_coords: Vector2i = tile_map.get_cell_atlas_coords(shifted_coordinates) - Vector2i(8, 0) 
			tile_map.set_cell(shifted_coordinates, 0, atlas_coords) 
			$DoorSFXPlayer.play()
