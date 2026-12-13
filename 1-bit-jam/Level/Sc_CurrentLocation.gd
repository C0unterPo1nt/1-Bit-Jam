extends HBoxContainer

@export var player: Node


func _ready() -> void:
	hide()
	player.connect("location_changed", _on_location_changed)
	player.connect("location_left", _on_location_left)


func _on_location_left():
	hide()


func _on_location_changed(location: DestinationNodeGoal):
	show()
	$Container/CurrentLocationNameLabel.text = location.location_name
