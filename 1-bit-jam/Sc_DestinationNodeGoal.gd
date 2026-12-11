extends Node3D

@onready var goal_trigger = $GoalTrigger

signal player_reached_goal()

func _on_goal_trigger_body_entered(body):
	if body is Player:
		player_reached_goal.emit()
		print("player entered trigger")
