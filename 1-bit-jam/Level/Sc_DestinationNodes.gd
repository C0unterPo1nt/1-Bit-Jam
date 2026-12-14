class_name DestinationNodeManager extends Node3D

var active_node: DestinationNodeGoal

@export var starting_node: DestinationNodeGoal
@export var destination_label: Label
@export var score_label: Label

var distance_to_location: float
var delivery_start_timestamp: int
var score: int

func _ready() -> void:
	start_game()

func start_game():
	var nodes = get_children()
	for n in nodes:
		n.deactivate()
	active_node = starting_node
	score = 0
	score_label.text = "Score//" + str(score)
	pick_new()

func pick_new():
	var previous_node_location: Vector3 = global_position
	var nodes = get_children()
	if active_node:
		previous_node_location = active_node.global_position
		if active_node.is_connected("player_reached_goal",_on_active_node_player_reached_goal):
			active_node.disconnect("player_reached_goal", _on_active_node_player_reached_goal)
		var idx = nodes.find(active_node)
		if idx >= 0:
			nodes.remove_at(idx)
	active_node = nodes.pick_random() as DestinationNodeGoal
	active_node.activate()
	active_node.player_reached_goal.connect(_on_active_node_player_reached_goal)
	destination_label.text = "Deliver to//" + active_node.location_name
	distance_to_location = (previous_node_location - active_node.global_position).length()
	delivery_start_timestamp = Time.get_ticks_msec()


func _on_active_node_player_reached_goal():
	AudioManager.success()
	var time_bonus = 60 - ((Time.get_ticks_msec() - delivery_start_timestamp) / 1000)
	if time_bonus < 0:
		time_bonus = 0
	var distance_bonus = distance_to_location / 10
	score += 100 + time_bonus + distance_bonus
	score_label.text = "Score//" + str(score)
	pick_new()
