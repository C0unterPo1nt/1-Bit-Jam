class_name AudioManager
extends Node

var running: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if running:
		if not $a_rolling.playing:
			$a_rolling.play()
		running = false
	else:
		$a_rolling.stop()


func run():
	# Meant to be called every frame the player is on the ground and running
	running = true


func jump():
	$JumpPlayer.play()


func boost():
	$BoostPlayer.play()


func die():
	$DiePlayer.play()
