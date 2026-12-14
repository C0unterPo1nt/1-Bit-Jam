extends Node

var run_speed: float = 0.0
var running: bool = false
var time_since_step: float = 100.0
var step_time: float = 0.0
@onready var a_run_player: AudioStreamPlayer = $RunPlayer
@onready var a_jump_player: AudioStreamPlayer = $JumpPlayer
@onready var a_boost_player: AudioStreamPlayer = $BoostPlayer
@onready var a_die_player: AudioStreamPlayer = $DiePlayer
@onready var a_success_player: AudioStreamPlayer = $SuccessPlayer
@onready var a_slide_player: AudioStreamPlayer = $SlidePlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if running:
		# max rate should basically be 0.1s per step
		# so some kind of inverse law
		if run_speed > 1:
			if run_speed < 10:
				step_time = 1.5 * (0.004 * 2.7 * pow(run_speed, 2) - 0.4 * 2.7 * run_speed + 10)
			else:
				step_time = 0.05 + 2 / (run_speed)
			#print(step_time)
			if time_since_step > step_time:
				a_run_player.play()
				time_since_step = 0.0
		time_since_step += delta
		running = false
	else:
		a_run_player.stop()
		time_since_step = 100


func run(run_speed_in: float):
	# Meant to be called every frame the player is on the ground and running
	running = true
	self.run_speed = run_speed_in


func jump():
	a_jump_player.play()


func boost():
	a_boost_player.play()


func die():
	a_die_player.play()


func success():
	a_success_player.play()
