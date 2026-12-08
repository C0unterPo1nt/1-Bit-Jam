extends Camera3D

@export var player: Node3D


func _physics_process(delta: float) -> void:
	transform = player.get_global_transform_interpolated()
