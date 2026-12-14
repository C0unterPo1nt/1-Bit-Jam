extends Control

@onready var hud = get_node("../HUD")


func _input(event: InputEvent) -> void:
	if event.is_action_released("pause") && !Console.is_visible():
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
