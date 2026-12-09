extends Camera3D

var mouse_sensitivity := 0.001


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		mouse_look(event)


func mouse_look(event: InputEvent):
	var yaw_axis = Vector3.UP # fixed global up
	var pitch_axis = global_transform.basis.x # camera's local right axis
	var yaw_rot = Quaternion(yaw_axis, -event.relative.x * mouse_sensitivity)
	var pitch_rot = Quaternion(pitch_axis, -event.relative.y * mouse_sensitivity)
	quaternion = (yaw_rot * pitch_rot * quaternion).normalized()
