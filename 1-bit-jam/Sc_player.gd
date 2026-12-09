extends CharacterBody3D

enum {
	GROUNDED,
	IN_AIR,
}

@export var input_direction := Vector3.ZERO
@export var accel_curve: Curve
@export var drag_curve: Curve

var state := GROUNDED
var input_accel := 30.0
var speed_limit := 60.0
var mouse_sensitivity := 0.001
var jump_velocity := Vector3.UP * 5.0
var drag_coefficient := 20.0


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _physics_process(delta: float) -> void:
	var accel := Vector3.ZERO
	if velocity.length() < 0.1:
		velocity = Vector3.ZERO
	match state:
		GROUNDED:
			if !is_on_floor():
				state = IN_AIR
			handle_move_input()
			var direction := Vector3.ZERO
			if input_direction.length_squared() == 0:
				drag(delta)
			else:
				accel = basis * input_direction * accel_curve.sample_baked(
					progress_to_speed_limit()
				) * input_accel
			velocity += accel * delta
		IN_AIR:
			if is_on_floor():
				state = GROUNDED
			velocity += get_gravity() * delta

	move_and_slide()


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var yaw_axis = Vector3.UP # fixed global up
		var pitch_axis = global_transform.basis.x # camera's local right axis
		var yaw_rot = Quaternion(yaw_axis, -event.relative.x * mouse_sensitivity)
		var pitch_rot = Quaternion(pitch_axis, -event.relative.y * mouse_sensitivity)
		quaternion = (yaw_rot * pitch_rot * quaternion).normalized()
	elif event.is_action_pressed("jump"):
		velocity += jump_velocity


func progress_to_speed_limit():
	return velocity.length() / speed_limit


func drag(delta: float):
	velocity = velocity.move_toward(
		Vector3.ZERO,
		drag_coefficient * drag_curve.sample_baked(progress_to_speed_limit()) * delta,
	)


func handle_move_input():
	var direction_vector := Vector3.ZERO
	direction_vector.z = Input.get_axis("move_forward", "move_backward")
	direction_vector.x = Input.get_axis("move_left", "move_right")
	input_direction = direction_vector.normalized()
