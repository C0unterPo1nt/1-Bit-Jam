class_name DestinationNodeGoal
extends Node3D

signal player_reached_goal()

@export var location_name: String

var active := false

@onready var goal_trigger = $GoalTrigger


func activate():
	$PacketMesh.show()
	active = true


func deactivate():
	$PacketMesh.hide()
	active = false


func _on_goal_trigger_body_entered(body):
	if body is Player:
		deactivate()
		player_reached_goal.emit()
