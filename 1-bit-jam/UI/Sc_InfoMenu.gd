extends Control

@onready var hud = get_node("../HUD")
@export var player: Node

@onready var main_text = $MainText


func _input(event: InputEvent) -> void:
	if event.is_action_released("interact") && !Console.is_visible():
		hud.visible = !hud.visible
		visible = !visible
		var tree = get_tree()
		tree.paused = !tree.paused
		var bus_index = AudioServer.get_bus_index("Music")
		AudioServer.set_bus_effect_enabled(
			bus_index,
			0,
			!AudioServer.is_bus_effect_enabled(bus_index, 0),
		)
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		elif Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _ready() -> void:
	hide()
	player.connect("location_changed", _on_location_changed)
	player.connect("location_left", _on_location_left)


func _on_location_left():
	main_text.text = "You are in the phone lines."


func _on_location_changed(location: DestinationNodeGoal):
	main_text.text = location.info_blurb
