extends StaticBody3D

var starting_pos: Vector3
@export var ending_pos: Vector3
@export var movement_time: float

func _ready():
	starting_pos = position
	ending_pos = starting_pos + ending_pos
	var tween = create_tween().set_loops()
	tween.tween_property(self, "position", ending_pos, movement_time)
	tween.tween_property(self, "position", starting_pos, movement_time)
