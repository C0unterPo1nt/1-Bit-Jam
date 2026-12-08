extends CharacterBody3D

enum {
	GROUNDED,
	IN_AIR,
}

var state := GROUNDED
@export var input_direction := Vector3.ZERO
var input_accel := 10.0
var speed_limit := Vector3(100.0, 0.0, 100.0)


func _physics_process(delta: float) -> void:
	var accel := Vector3.ZERO
	match state:
		GROUNDED:
			if !is_on_floor():
				state = IN_AIR
			handle_move_input()
			velocity = velocity.move_toward(speed_limit * input_direction, input_accel * delta)
		IN_AIR:
			if is_on_floor():
				state = GROUNDED
			velocity += get_gravity() * delta

	move_and_slide()


func handle_move_input():
	var direction_vector := Vector3.ZERO
	direction_vector.z = Input.get_axis("move_forward", "move_backward")
	direction_vector.x = Input.get_axis("move_left", "move_right")
	input_direction = direction_vector.normalized()
