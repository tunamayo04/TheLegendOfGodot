class_name ShiftingCamera
extends Camera2D

func move(world_position: Vector2) -> void:
	var room_x: int = floor(world_position.x / Global.ROOM_W)
	var room_y: int = floor(world_position.y / Global.ROOM_H)

	global_position = Vector2(
		room_x * Global.ROOM_W + Global.ROOM_W / 2,
		(room_y * Global.ROOM_H + Global.ROOM_H / 2) - (1.55 * 16 * Global.GLOBAL_SCALE)
	)
