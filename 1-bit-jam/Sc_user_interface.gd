extends Control

@export var player: Node3D

var velocity_suffix = " m/s"


func _physics_process(delta: float) -> void:
	$VelocityMonitor.text = str(player.velocity.length()) + velocity_suffix
	$StateMonitor.text = "state " + str(player.state)
