class_name Enemy
extends RigidBody3D

var aggression = 0

@export var target: Player

@export var node_target: DestinationNodeGoal = null


func _ready():
	pass

func _physics_process(delta):
	if node_target != null and (global_position - node_target.global_position + Vector3(0,10,0)).length() < 30:
		node_target = null

	var target_direction
	if node_target != null:
		target_direction = (node_target.global_position + Vector3(0,10,0) - global_position).normalized()
	else:
		target_direction = (target.global_position - global_position).normalized()
	linear_velocity = (target_direction * (1000+(aggression*100))*delta)
	look_at(target_direction+global_position)
		
	

func _on_area_entered(body):
	if body is Player:
		print("Gameover")
	if body is DestinationNodeGoal and body == node_target:
		node_target = null


func _on_area_3d_body_entered(body):
	if body is Player:
		print("Gameover")
