extends Node3D

var time: float = 0.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += delta
	$Camera3D.rotation.y = sin(time / 3) * 0.7
	$Camera3D.position.z = sin(time / 4) * 2
