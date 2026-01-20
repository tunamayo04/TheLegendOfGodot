extends Node

var player_state: Dictionary = {
	"collected_items": {
		"wooden_sword": true
	}
}

var audio_player: Node
var link: Node

func _ready() -> void:
	audio_player = get_tree().get_first_node_in_group("audio")
	link = get_tree().get_first_node_in_group("player")

func add_collected_item(item: String) -> void:
	player_state["collected_items"][item] = true

func has_item(item: String) -> bool:
	return player_state["collected_items"].has(item) && player_state["collected_items"][item]
