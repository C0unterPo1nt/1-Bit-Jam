extends Control

signal done

@onready var timer: Timer = $Timer


func start():
	show()
	$TransmissionLabel.show()
	timer.start()
	await timer.timeout
	$TransmissionLabel.hide()
	$ControlLabel.show()
	timer.start()
	await timer.timeout
	$ControlLabel.hide()
	hide()
	done.emit()
