class_name Enemy
extends RigidBody3D

@export var target: Player
@export var node_target: DestinationNodeGoal = null
@export var nodes_till_awake = 3
@export var gameover_menu:Control
@export var destination_node_manager:DestinationNodeManager

var awake = false
var aggression = 0
var start_position: Vector3
var start_rotation: Vector3

func _ready():
	start_position = global_position
	start_rotation = global_rotation

func _physics_process(delta):
	if awake:
		if node_target != null and (global_position - node_target.global_position + Vector3(0,10,0)).length() < 30:
			node_target = null

		var target_direction
		if node_target != null:
			target_direction = (node_target.global_position + Vector3(0,10,0) - global_position).normalized()
		else:
			target_direction = (target.global_position - global_position).normalized()
		linear_velocity = (target_direction * (1000+(aggression*300))*delta)
		look_at(target_direction+global_position)
		
func reset_enemy():
	global_position = start_position
	global_rotation = start_rotation
	linear_velocity = Vector3.ZERO
	aggression = 0
	nodes_till_awake = 3
	awake = false

func _on_area_3d_body_entered(body):
	if body is Player:
		gameover_menu.display_gameover(destination_node_manager.score)
		
func player_reached_node(new_node_target):
	if nodes_till_awake > 0:
		nodes_till_awake -= 1
		if nodes_till_awake == 0:
			awake = true
			node_target = new_node_target
	else:
		aggression += 1
		node_target = new_node_target
