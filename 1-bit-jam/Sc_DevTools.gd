extends Control

@export var player: Node3D

var velocity_suffix = " m/s"


func _ready() -> void:
	Console.add_command("debug", toggle_visibility, [], 0, "Toggle the debug interface")


func _physics_process(delta: float) -> void:
	$VelocityMonitor.text = str(player.velocity.length()) + velocity_suffix
	$StateMonitor.text = "state " + str(player.state)


func toggle_visibility():
	visible = !visible
