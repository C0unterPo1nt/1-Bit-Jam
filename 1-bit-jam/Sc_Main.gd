extends Node

var main_menu: Node
var world_scene: PackedScene = load("res://Level/S_world.tscn")


func _ready() -> void:
	var main_menu_scene: PackedScene = load("res://UI/S_MainMenu.tscn")
	main_menu = main_menu_scene.instantiate()
	main_menu.start_game_pressed.connect(start_game)
	add_child(main_menu)


func start_game():
	main_menu.queue_free()
	load_world()


func load_world():
	var world: Node = world_scene.instantiate()
	add_child(world)
