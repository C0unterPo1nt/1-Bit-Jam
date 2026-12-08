extends Line2D

@export var point1: Control
@export var point2: Control

func _ready():
	add_point(to_local(point1.global_position))
	add_point(to_local(point2.global_position))

func _process(delta ):
	pass
