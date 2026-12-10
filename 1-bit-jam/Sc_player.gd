extends CharacterBody3D

enum {
	GROUNDED,
	IN_AIR,
	WALL_RUN,
}

@export var accel_curve: Curve
@export var drag_curve: Curve

var input_direction := Vector3.ZERO

var state := GROUNDED:
	set(new_state):
		match state:
			WALL_RUN:
				gravity_coefficient = 1.0
		match new_state:
			WALL_RUN:
				gravity_coefficient = 0.7
				wall_normal = get_wall_normal()
				var wall_plane = Plane(wall_normal)
				wall_run_trajectory = wall_plane.project(velocity)
				wall_run_trajectory.y = 0
				wall_run_trajectory = wall_run_trajectory.normalized()
		state = new_state
var input_accel := 80.0
var speed_limit := 60.0
var jump_velocity := Vector3.UP * 10.0
var wall_kick_velocity := 10.0
var drag_coefficient := 20.0
var wall_run_trajectory: Vector3
var wall_normal: Vector3
var min_wall_run_velocity := 1.0
var wall_rejection_speed := 2.0
var gravity_coefficient := 1.0


func _ready() -> void:
	Console.console_opened.connect(disable_process)
	Console.console_closed.connect(enable_process)


func _physics_process(delta: float) -> void:
	handle_move_input()
	match state:
		GROUNDED:
			if !is_on_floor():
				state = IN_AIR
				return
			drag(delta)
			accelerate_grounded(delta)
		IN_AIR:
			if is_on_floor():
				state = GROUNDED
				return
			if is_on_wall():
				if get_last_slide_collision().get_depth() > .001:
					state = WALL_RUN
					return
			gravity(delta)
		WALL_RUN:
			if !is_on_wall():
				state = IN_AIR
				return
			if is_on_floor():
				state = GROUNDED
				return
			if Plane(Vector3.UP).project(velocity).length() < min_wall_run_velocity:
				state = IN_AIR
				velocity += wall_normal * wall_rejection_speed
			drag(delta)
			accelerate_wall(delta)
			gravity(delta)
			snap_to_wall()

	move_and_slide()


func _input(event: InputEvent) -> void:
	match state:
		GROUNDED:
			if event.is_action_pressed("jump"):
				velocity += jump_velocity
		WALL_RUN:
			if event.is_action_pressed("jump"):
				velocity += wall_kick_velocity * (get_wall_normal() + Vector3.UP).normalized()


func disable_process():
	process_mode = Node.PROCESS_MODE_DISABLED


func enable_process():
	process_mode = Node.PROCESS_MODE_INHERIT


func snap_to_wall():
	velocity -= wall_normal


func progress_to_speed_limit():
	return velocity.length() / speed_limit


func gravity(delta: float):
	velocity += gravity_coefficient * get_gravity() * delta


func drag(delta: float):
	velocity = velocity.move_toward(
		Vector3.ZERO,
		drag_coefficient * drag_curve.sample_baked(progress_to_speed_limit()) * delta,
	)


func accelerate_wall(delta: float):
	var direction = input_direction.project(wall_run_trajectory).normalized()
	accelerate(direction, delta)


func accelerate_grounded(delta: float):
	var direction = Plane(get_floor_normal()).project(input_direction).normalized()
	accelerate(direction, delta)


func accelerate(direction: Vector3, delta):
	var accel = direction * accel_curve.sample_baked(progress_to_speed_limit()) * input_accel
	velocity += accel * delta


func handle_move_input():
	var direction_vector := Vector3.ZERO
	direction_vector.z = Input.get_axis("move_forward", "move_backward")
	direction_vector.x = Input.get_axis("move_left", "move_right")
	input_direction = $Camera3D.basis * direction_vector.normalized()
