extends Label

@export var player: Node3D

var text_suffix = " m/s"


func _physics_process(delta: float) -> void:
	text = str(player.velocity.length()) + text_suffix + "\n" + str(player.input_direction)
