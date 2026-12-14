extends RigidBody3D

func _process(delta):
	rotate(Vector3.UP, delta)
