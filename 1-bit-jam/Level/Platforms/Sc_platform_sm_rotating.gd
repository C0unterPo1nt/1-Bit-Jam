extends StaticBody3D

@export var rotation_speed = 0.1

func _process(delta):
	rotate(Vector3.FORWARD, delta * rotation_speed)
