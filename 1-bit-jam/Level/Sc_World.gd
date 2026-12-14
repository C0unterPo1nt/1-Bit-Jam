class_name World extends Node3D


func _ready() -> void:
	Console.add_command("tp", teleport_player, ["to"], 1)
	Console.add_command_autocomplete_list("tp", ["stanford", "ucla", "ucsb", "rand", "ames", "sri"])


func teleport_player(to: String):
	var location: DestinationNodeGoal
	match to:
		"stanford":
			location = $DestinationNodeManager/DestinationNodeGoalStanford
		"ucla":
			location = $DestinationNodeManager/DestinationNodeGoalUCLA
		"ucsb":
			location = $DestinationNodeManager/DestinationNodeGoalUCSB
		"rand":
			location = $DestinationNodeManager/DestinationNodeGoalRAND
		"ames":
			location = $DestinationNodeManager/DestinationNodeGoalAmes
		"sri":
			location = $DestinationNodeManager/DestinationNodeGoalSRI
		_:
			location = $DestinationNodeManager/DestinationNodeGoalSRI
	$Player.global_position = location.global_position + Vector3(0, 4, 4)
	$Player.velocity = Vector3.ZERO


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
