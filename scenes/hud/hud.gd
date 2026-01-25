class_name Hud
extends CanvasLayer

@export var rupees_chars: Node2D
@export var small_keys_chars: Node2D
@export var item_a: HudItem
@export var item_b: HudItem
@export var hearts: Node2D
@export var player: Player
@export var map: Map

@onready var health: HealthComponent = player.health_component
@onready var inventory_manager: InventoryManager = player.inventory_manager

func _ready() -> void:
	health.health_changed.connect(_update_hearts)
	
	inventory_manager.rupees_changed.connect(_update_rupees)
	inventory_manager.small_keys_changed.connect(_update_small_keys)
	inventory_manager.key_item_picked_up.connect(_update_map)
	
	player.attack_component.item_equipped_a.connect(_update_item_a)
	player.attack_component.item_equipped_b.connect(_update_item_b)
	player.camera.room_changed.connect(map.move_player)
	
	_update_hearts(health.current_health, health.max_health)

func _update_hearts(new_health: float, new_max_health: float) -> void:
	var heart_list: Array[Node] = hearts.get_children()
	var current_hearts: float = 0.0

	heart_list.reverse()
	for i: int in range(heart_list.size()):
		var heart: Node = heart_list[i]

		if i >= new_max_health:
			# extra hearts → black
			heart.texture = heart.no_heart
		elif current_hearts + 1.0 <= new_health:
			# full
			heart.texture = heart.full_heart
			current_hearts += 1.0
		elif current_hearts + 0.5 <= new_health:
			# half
			heart.texture = heart.half_heart
			current_hearts += 0.5
		else:
			# empty
			heart.texture = heart.empty_heart

func _update_item_a(item: String) -> void:
	item_a.set_item(item)

func _update_item_b(item: String) -> void:
	pass

func _update_rupees(rupees: int) -> void:
	var characters: Array[Node] = rupees_chars.get_children()
	
	var rupees_str: String = str(rupees)
	if len(rupees_str) == 2:
		rupees_str = "x" + rupees_str
	elif len(rupees_str) == 1:
		rupees_str = "x" + rupees_str + " "
	
	for i: int in range(0, 3):
		characters[i].texture = characters[i].char_dict[rupees_str[i]]
		
		
func _update_small_keys(keys: int) -> void:
	var characters: Array[Node] = small_keys_chars.get_children()
	
	var keys_str: String = str(keys)
	if len(keys_str) == 2:
		keys_str = "x" + keys_str
	elif len(keys_str) == 1:
		keys_str = "x" + keys_str + " "
	
	for i: int in range(0, 3):
		characters[i].texture = characters[i].char_dict[keys_str[i]]

func _update_map(item: InventoryManager.KeyItems) -> void:
	print_debug(item)
	if item == InventoryManager.KeyItems.MAP:
		map.toggle_map_nodes(true)
	elif item == InventoryManager.KeyItems.COMPASS:
		map.toggle_boss_node(true)
