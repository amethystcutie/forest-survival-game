class_name ItemEntity
extends Node3D

@export var stack := ItemStack.empty()

var player: Player
var velocity_y := 0.0

@onready var gravity = PhysicsServer3D.area_get_param(get_viewport().find_world_3d().space, PhysicsServer3D.AREA_PARAM_GRAVITY)

func _ready() -> void:
	$Sprite3D.texture = null
	update()
	
	$Area3D.body_entered.connect(func(body: Node3D):
		if body is Player: 
			if body.dead != true: player = body
	)
	
	$Area3D.body_exited.connect(func(body: Node3D):
		if body is Player: player = null
	)

	
func update() -> void:
	if !(stack is ItemStack): return
	if stack.is_empty(): return
	
	$Sprite3D.texture = stack.item.texture

func _physics_process(delta: float) -> void:
	if player:
		global_position = global_position.move_toward(player.global_position, 1.0 - exp(-12.0 * delta))

		if global_position.distance_to(player.global_position) < 0.3:
			var added = player.inventory.add(stack)
			if added: 
				queue_free() 
			else:
				player = null
	else:
		if $RayCast3D.is_colliding():
			var floor_y: float = $RayCast3D.get_collision_point().y
			if global_position.y - floor_y <= 0.2:
				velocity_y = 0.0
		else:
			velocity_y -= gravity * delta
		global_position.y += velocity_y * delta
		
