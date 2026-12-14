extends Control

@onready var game_over_label = $GameOverLabel
@export var enemy: Enemy
@export var destination_node_manager: DestinationNodeManager
@export var world: World
@export var intro_sequence: Control
@export var player: Player
@export var hud: Control


func display_gameover(score):
	visible = true
	game_over_label.text = "You delivered " + str(score) + " bits of data!  Well done."
	var tree = get_tree()
	tree.paused = true
	var bus_index = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_effect_enabled(
		bus_index,
		0,
		!AudioServer.is_bus_effect_enabled(bus_index, 0),
	)
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func restart_game():
	visible = false
	var tree = get_tree()
	tree.paused = false
	destination_node_manager.start_game()
	enemy.reset_enemy()
	world.teleport_player("ucsb")
	var bus_index = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_effect_enabled(
		bus_index,
		0,
		!AudioServer.is_bus_effect_enabled(bus_index, 0),
	)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	player.process_mode = Node.PROCESS_MODE_DISABLED
	hud.hide()
	intro_sequence.start()

	print("Insert more restart code here")
