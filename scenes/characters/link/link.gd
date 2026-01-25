class_name Player
extends CharacterBody2D

signal triforce_picked_up

@export var inventory_manager: InventoryManager
@export var attack_component: AttackComponent
@export var movement_component: MovementComponent
@export var health_component: HealthComponent
@export var camera: ShiftingCamera
@export var sprite: FlickerSprite

func _ready() -> void:
	movement_component.body = self
	movement_component.sprite = sprite
	
	attack_component.movement_component = movement_component
	attack_component.sprite = sprite
	
	$FlashTimer.timeout.connect(sprite.disable_flicker)
	health_component.health_changed.connect(func(current_health: float, max_health: float) -> void: 
		if current_health < max_health:
			attack_component.can_use_sword_beam = false
		else:
			attack_component.can_use_sword_beam = true
	)
	
	call_deferred("connect_collectibles")
	
	get_tree().node_added.connect(_on_node_added)
	
	# Debug stuff
	GameManager.add_collected_item("wooden_sword")
	attack_component.call_deferred("equip_item_a", "wooden_sword")

func _process(delta: float) -> void:
	camera.move(global_position)

func _physics_process(delta: float) -> void:
	movement_component.physics_process(delta)

func _on_node_added(node: Node) -> void:
	if node is Collectible:
		connect_collectible(node)

func connect_collectibles() -> void:
	for collectible: Collectible in get_tree().get_nodes_in_group("collectibles"):
		connect_collectible(collectible)

func connect_collectible(collectible: Collectible) -> void:
	if collectible is HeartCollectible:
		collectible.picked_up.connect(pickup_heart)
	elif collectible is RupeeCollectible:
		collectible.picked_up.connect(pickup_rupee)
	elif collectible is KeyItemCollectible:
		collectible.picked_up.connect(pickup_key_item)
	elif collectible is SmallKeyCollectible:
		collectible.picked_up.connect(pickup_small_key)
	elif collectible is HeartContainer:
		collectible.picked_up.connect(pickup_heart_container)

func pickup_key_item(item: KeyItemCollectible) -> void:
	if item.item_type == InventoryManager.KeyItems.TRIFORCE_PIECE:
		pickup_triforce_piece(item)
		return
		
	inventory_manager.pickup_key_item(item.item_type)

	movement_component.can_move = false
	sprite.flip_h = false
	sprite.play("pick_up_one_hand")

	item.global_position = global_position + item.pickup_offset * Global.GLOBAL_SCALE

	await item.get_node("PickupSoundPlayer").finished
	await item.get_node("KeyItemSoundPlayer").finished

	item.queue_free()
	reset_after_action()
	
func pickup_triforce_piece(piece: KeyItemCollectible) -> void:
	movement_component.can_move = false
	sprite.flip_h = false
	sprite.play("pick_up_two_hands")
	
	piece.global_position = global_position + piece.pickup_offset * Global.GLOBAL_SCALE

	await piece.get_node("PickupSoundPlayer").finished
	await piece.get_node("KeyItemSoundPlayer").finished
	
	triforce_picked_up.emit()

func pickup_rupee(value: int) -> void:
	inventory_manager.add_rupees(value)
	
func pickup_heart() -> void:
	health_component.damage(-1)
	
func pickup_small_key() -> void:
	inventory_manager.add_small_key()

func pickup_heart_container() -> void:
	health_component.add_max_health(1)

func reset_after_action() -> void:
	movement_component.can_move = true
	sprite.play("walk_down")
	movement_component.facing_direction = Vector2.DOWN

func start_flicker(area: Area2D) -> void:
	if area is HitBox:
		$FlashTimer.start(0.3)
		sprite.enable_flicker()
