extends TextureRect

@export var player: Player
@onready var camera = player.get_node("Camera3D")


func _process(delta: float) -> void:
	rotation = camera.rotation.y
