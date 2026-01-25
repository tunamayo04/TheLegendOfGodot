class_name Map
extends ColorRect

@export var dungeon_room: PackedScene
@export var player_icon: PackedScene
@export var boss_icon: PackedScene
@export var margin: float

var dungeon_map: Array[Array] = [
	[0, 0, 0, 0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0, 0, 0, 0],
	[0, 0, 0, 1, 1, 0, 0, 0, 0],
	[0, 0, 0, 0, 1, 0, 1, 3, 0],
	[0, 0, 1, 1, 1, 1, 1, 0, 0],
	[0, 0, 0, 1, 1, 1, 0, 0, 0],
	[0, 0, 0, 0, 1, 0, 0, 0, 0],
	[0, 0, 0, 1, 2, 1, 0, 0, 0],
]

var player_icon_starting_position: Vector2
var player_icon_instance: ColorRect
var boss_icon_instance: ColorRect
var room_size: Vector2

func _ready() -> void:
	draw_dungeon_map()
	$MapNodes.visible = false
	$BossNode.visible = false

func draw_dungeon_map() -> void:
	var dungeon_room_instance: ColorRect = dungeon_room.instantiate()
	var width: int = floor(size.x / (dungeon_room_instance.size.x + margin))
	var height: int = floor(size.y / (dungeon_room_instance.size.y + margin))
	room_size = Vector2(dungeon_room_instance.size.x, dungeon_room_instance.size.y)
	
	dungeon_map.reverse()
	for x: int in range(width):
		for y: int in range(height):
			if dungeon_map[y][x] == 0:
				continue
				
			var room_instance: ColorRect = dungeon_room.instantiate()
			room_instance.position += Vector2(x * room_instance.size.x, -y * room_instance.size.y)
			room_instance.position += Vector2(x * margin, -y * margin)
			$MapNodes.add_child(room_instance)
			
			if dungeon_map[y][x] == 2:
				player_icon_instance = player_icon.instantiate()
				
				player_icon_instance.position = room_instance.position
				player_icon_instance.position.x += room_instance.size.x / 2 - player_icon_instance.size.x / 2
				add_child(player_icon_instance)
				
				player_icon_starting_position = player_icon_instance.position
			elif dungeon_map[y][x] == 3:
				boss_icon_instance = boss_icon.instantiate()
				 
				boss_icon_instance.position = room_instance.position
				boss_icon_instance.position.x += room_instance.size.x / 2 - boss_icon_instance.size.x / 2
				$BossNode.add_child(boss_icon_instance)
			
	color = Color.BLACK

func move_player(x: int, y: int) -> void:
	player_icon_instance.position = player_icon_starting_position + Vector2(x * room_size.x, y * room_size.y)
	player_icon_instance.position += Vector2(x * margin, y * margin)
	
func toggle_map_nodes(is_visible: bool) -> void:
	$MapNodes.visible = is_visible
	
func toggle_boss_node(is_visible: bool) -> void:
	$BossNode.visible = is_visible
