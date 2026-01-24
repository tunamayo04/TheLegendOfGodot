class_name ShiftingCamera
extends Camera2D

signal room_changed(x: int, y: int)

var previous_x: int
var previous_y: int

func move(world_position: Vector2) -> void:
	var room_x: int = floor(world_position.x / Global.ROOM_W)
	var room_y: int = floor(world_position.y / Global.ROOM_H)

	global_position = Vector2(
		room_x * Global.ROOM_W + Global.ROOM_W / 2,
		(room_y * Global.ROOM_H + Global.ROOM_H / 2) - (1.5 * 16 * Global.GLOBAL_SCALE)
	)
	
	if room_x != previous_x or room_y != previous_y:
		room_changed.emit(room_x, room_y)
		
	previous_x = room_x
	previous_y = room_y
