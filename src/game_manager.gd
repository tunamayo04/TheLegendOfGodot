extends Node

var current_kill_count: int = 0
var player_state: Dictionary = {
	"collected_items": {
		"wooden_sword": true
	}
}

func add_collected_item(item: String) -> void:
	player_state["collected_items"][item] = true

func has_item(item: String) -> bool:
	return player_state["collected_items"].has(item) && player_state["collected_items"][item]

func increase_and_retrieve_kill_count() -> int:
	current_kill_count = (current_kill_count + 1) % 10
	return current_kill_count
