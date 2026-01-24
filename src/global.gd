extends Node

const GLOBAL_SCALE: int = 4
const ROOM_W: int = 256 * GLOBAL_SCALE
const ROOM_H: int = 176 * GLOBAL_SCALE
const TILE_SIZE: int = 16 * GLOBAL_SCALE

const CARDINAL_DIRECTIONS: Array[Vector2] = [
	Vector2.RIGHT,
	Vector2.LEFT,
	Vector2.UP,
	Vector2.DOWN
]
var DIAGONAL_DIRECTIONS: Array[Vector2] = [
	(Vector2.RIGHT + Vector2.UP).normalized(),
	(Vector2.RIGHT + Vector2.DOWN).normalized(),
	(Vector2.LEFT + Vector2.UP).normalized(),
	(Vector2.LEFT + Vector2.DOWN).normalized()
]
var ALL_DIRECTIONS: Array[Vector2] = CARDINAL_DIRECTIONS + DIAGONAL_DIRECTIONS
