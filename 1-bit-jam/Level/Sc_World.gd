class_name World extends Node3D

@export var player: Player


func _ready() -> void:
	Console.add_command("tp", teleport_player, ["to"], 1)
	Console.add_command_autocomplete_list("tp", ["stanford", "ucla", "ucsb", "rand", "ames", "sri"])
	run_intro()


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


func _on_transmission_control_done() -> void:
	player.process_mode = Node.PROCESS_MODE_INHERIT
	$UserInterface/HUD.show()


func run_intro():
	$Player.process_mode = Node.PROCESS_MODE_DISABLED
	$UserInterface/IntroSequence.start()
