extends Control

signal done

@onready var timer: Timer = $Timer


func start():
	show()
	AudioManager.a_slide_player.play()
	$TransmissionLabel.show()
	timer.start()
	await timer.timeout
	$TransmissionLabel.hide()
	AudioManager.a_slide_player.play()
	$ControlLabel.show()
	timer.start()
	await timer.timeout
	$ControlLabel.hide()
	hide()
	done.emit()
