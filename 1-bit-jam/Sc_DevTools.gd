extends Control

@export var player: Player
@export var destination_nodes: DestinationNodeManager

var velocity_suffix = " m/s"


func _ready() -> void:
	Console.add_command("debug", toggle_visibility, [], 0, "Toggle the debug interface")


func _physics_process(delta: float) -> void:
	$VelocityMonitor.text = str(player.velocity.length()) + velocity_suffix
	$StateMonitor.text = "state " + str(player.state)
	$ActiveDestinationNodeMonitor.text = "Active Destination: " + destination_nodes \
			.active_node \
			.location_name


func toggle_visibility():
	visible = !visible
