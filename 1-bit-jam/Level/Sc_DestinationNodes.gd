class_name DestinationNodeManager extends Node3D

var active_node: DestinationNodeGoal


func _ready() -> void:
	pick_new()


func pick_new():
	if active_node:
		active_node.disconnect("player_reached_goal", _on_active_node_player_reached_goal)
	var nodes = get_children()
	if active_node:
		var idx = nodes.find(active_node)
		if idx >= 0:
			nodes.remove_at(idx)
	active_node = nodes.pick_random() as DestinationNodeGoal
	active_node.activate()
	active_node.player_reached_goal.connect(_on_active_node_player_reached_goal)


func _on_active_node_player_reached_goal():
	pick_new()
