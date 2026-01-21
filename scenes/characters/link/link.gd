class_name Player
extends CharacterBody2D

@export var rupee_manager: RupeeManager
@export var attack_component: AttackComponent
@export var movement_component: MovementComponent
@export var health_component: HealthComponent
@export var camera: ShiftingCamera
@export var sprite: AnimatedSprite2D

var rupees: int

func _ready() -> void:
	movement_component.body = self
	movement_component.sprite = sprite
	
	attack_component.movement_component = movement_component
	attack_component.sprite = sprite
	
	health_component.health_changed.connect(func(current_health: float, max_health: float) -> void: 
		if current_health < max_health:
			attack_component.can_use_sword_beam = false
		else:
			attack_component.can_use_sword_beam = true
	)
	
	call_deferred("connect_collectibles")
	
	GameManager.add_collected_item("wooden_sword")
	attack_component.call_deferred("equip_item_a", "wooden_sword")

func _process(_delta: float) -> void:
	camera.move(global_position)

func _physics_process(delta: float) -> void:
	movement_component.physics_process(delta)

func connect_collectibles() -> void:
	for collectible: Collectible in get_tree().get_nodes_in_group("collectibles"):
		if collectible.is_key_item:
			collectible.key_item_picked_up.connect(pickup_item)
		else:
			collectible.rupee_picked_up.connect(pickup_rupee)

func pickup_item(item: Collectible) -> void:
	GameManager.add_collected_item("wooden_sword")

	movement_component.can_move = false
	sprite.flip_h = false
	sprite.play("pick_up_one_hand")

	item.global_position += Vector2(-4, -8) * Global.GLOBAL_SCALE

	await item.get_node("PickupSoundPlayer").finished
	await item.get_node("KeyItemSoundPlayer").finished
	
	attack_component.equip_item_a("wooden_sword")

	item.queue_free()
	reset_after_action()

func pickup_rupee(value: int) -> void:
	rupee_manager.add_rupees(value)

func _on_hurt_box_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		health_component.damage(0.5)

func reset_after_action() -> void:
	movement_component.can_move = true
	sprite.play("walk_down")
	movement_component.facing_direction = Vector2.DOWN
