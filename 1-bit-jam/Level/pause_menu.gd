extends Control

@onready var hud = get_node("../HUD")


func _input(event: InputEvent) -> void:
	if event.is_action_released("pause") && !Console.is_visible():
		hud.visible = !hud.visible
		visible = !visible
		var tree = get_tree()
		tree.paused = !tree.paused
