class_name Player
extends CharacterBody3D

enum {
	GROUNDED,
	IN_AIR,
	WALL_RUN,
	GOD_MODE,
}

signal location_changed(location)
signal location_left()

@export var accel_curve: Curve
@export var drag_curve: Curve
@export var respawn_height = -10

var input_direction := Vector3.ZERO

var state := GROUNDED:
	set(new_state):
		if new_state == state:
			return
		match state:
			GROUNDED:
				is_braking = false
			IN_AIR:
				remaining_air_brakes = maximum_air_brakes
		match new_state:
			IN_AIR:
				remaining_air_jumps = 1
				gravity_scale = arial_gravity
			WALL_RUN:
				wall_run_trajectory = project_to_wall(velocity)
				wall_run_trajectory.y = max(velocity.y, 0.0)
				wall_run_trajectory = wall_run_trajectory.normalized()
				velocity.y = max(velocity.y, 0.0)
				gravity_scale = wall_run_gravity
		state = new_state
var input_accel := 80.0
var speed_limit := 100.0
var jump_velocity := 10.0
var jump_strafe := 10.0
var remaining_air_jumps := 0
var wall_kick_velocity := 20.0
var drag_coefficient := 20.0
var wall_run_trajectory: Vector3
var wall_normal: Vector3
var min_wall_run_velocity := 1.0
var wall_rejection_speed := 2.0
var god_speed := 100.0
var is_braking := false
var maximum_air_brakes := 1
var remaining_air_brakes := maximum_air_brakes
var braking_potential := 0.0
var braking_accel := 200.0
var braking_threshold := 5.0
var wall_run_gravity := .55
var arial_gravity := 2.0
var gravity_scale := 1.0
var respawn_location: Vector3
var current_location: DestinationNodeGoal:
	set(location):
		location_changed.emit(location)
		current_location = location


func _ready() -> void:
	Console.console_opened.connect(disable_process)
	Console.console_closed.connect(enable_process)
	Console.add_command("god_mode", toggle_god_mode)


func _physics_process(delta: float) -> void:
	#print(state)
	handle_move_input()
	match state:
		GROUNDED:
			if !is_on_floor():
				state = IN_AIR
				return
			drag(delta)
			accelerate_grounded(delta)
			brake(delta)
			AudioManager.run(self.velocity.length())
		IN_AIR:
			if is_on_floor():
				state = GROUNDED
				return
			if is_on_wall():
				if get_last_slide_collision().get_depth() > .001:
					state = WALL_RUN
					return
			gravity(delta)
			brake(delta)
		WALL_RUN:
			if !is_on_wall():
				state = IN_AIR
				return
			if is_on_floor():
				state = GROUNDED
				return
			if velocity.length() < min_wall_run_velocity:
				state = IN_AIR
				velocity += wall_normal * wall_rejection_speed
			drag(delta)
			accelerate_wall(delta)
			gravity(delta)
			brake(delta)
			snap_to_wall()
			AudioManager.run(self.velocity.length())
		GOD_MODE:
			velocity = input_direction * god_speed

	move_and_slide()

	if (global_position.y < respawn_height):
		AudioManager.die()
		respawn()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("brake"):
		is_braking = true
	match state:
		GROUNDED:
			if event.is_action_pressed("jump"):
				velocity.y = jump_velocity
				AudioManager.jump()
			if event.is_action_released("brake"):
				brake_boost(project_to_floor(forward_vector()))
		IN_AIR:
			if event.is_action_pressed("jump") and remaining_air_jumps > 0:
				remaining_air_jumps -= 1
				velocity.y = jump_velocity
				velocity = velocity.rotated(
					Vector3.UP,
					(PI / 8) * -Input.get_axis("move_left", "move_right"),
				)
				AudioManager.jump()
			if event.is_action_released("brake"):
				if remaining_air_brakes > 0:
					remaining_air_brakes -= 1
					brake_boost(forward_vector())
				else:
					is_braking = false
					braking_potential = 0.0
		WALL_RUN:
			if event.is_action_pressed("jump"):
				velocity += wall_kick_velocity * (get_wall_normal() + Vector3.UP).normalized()
				AudioManager.jump()
			if event.is_action_released("brake"):
				brake_boost(project_to_wall(forward_vector()))


func project_to_wall(vector: Vector3):
	wall_normal = get_wall_normal()
	var wall_plane = Plane(wall_normal)
	return wall_plane.project(vector)


func toggle_god_mode():
	if state == GOD_MODE:
		state = IN_AIR
	else:
		state = GOD_MODE


func enter_location(location: DestinationNodeGoal):
	respawn_location = location.global_position + Vector3(0, 4, 0)
	current_location = location


func leave_location():
	location_left.emit()


func brake(delta: float):
	if is_braking:
		var braking_ammount = braking_accel * delta
		if velocity.length() > braking_threshold:
			braking_potential += braking_ammount
		velocity += braking_ammount * -velocity.normalized()


func forward_vector():
	return $Camera3D.basis * Vector3.FORWARD


func brake_boost(direction: Vector3):
	is_braking = false
	velocity += direction * braking_potential
	braking_potential = 0.0
	AudioManager.boost()


func disable_process():
	process_mode = Node.PROCESS_MODE_DISABLED


func enable_process():
	process_mode = Node.PROCESS_MODE_INHERIT


func snap_to_wall():
	velocity -= wall_normal


func progress_to_speed_limit():
	return velocity.length() / speed_limit


func gravity(delta: float):
	velocity += get_gravity() * delta * gravity_scale


func drag(delta: float):
	velocity = velocity.move_toward(
		Vector3.ZERO,
		drag_coefficient * drag_curve.sample_baked(progress_to_speed_limit()) * delta,
	)


func accelerate_wall(delta: float):
	var direction = input_direction.project(wall_run_trajectory).normalized()
	accelerate(direction, delta)


func project_to_floor(vector: Vector3):
	return Plane(get_floor_normal()).project(vector)


func accelerate_grounded(delta: float):
	var direction = project_to_floor(input_direction).normalized()
	accelerate(direction, delta)


func accelerate(direction: Vector3, delta):
	var accel = direction * accel_curve.sample_baked(progress_to_speed_limit()) * input_accel
	velocity += accel * delta


func handle_move_input():
	var direction_vector := Vector3.ZERO
	direction_vector.z = Input.get_axis("move_forward", "move_backward")
	direction_vector.x = Input.get_axis("move_left", "move_right")
	input_direction = $Camera3D.basis * direction_vector.normalized()


func respawn():
	global_position = respawn_location
	velocity = Vector3.ZERO
