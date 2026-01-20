class_name Hud
extends CanvasLayer

@export var item_a: HudItem
@export var item_b: HudItem
@export var hearts: Node2D
@export var player: Player

@onready var health: HealthComponent = player.health_component

func _ready() -> void:
	health.health_changed.connect(_update_hearts)
	player.attack_component.item_equipped_a.connect(_update_item_a)
	player.attack_component.item_equipped_b.connect(_update_item_b)
	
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
