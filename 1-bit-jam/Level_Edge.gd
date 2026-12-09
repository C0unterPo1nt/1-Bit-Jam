@tool
extends Button

@export var Destination_Node1: Control
@export var Destination_Node2: Control
@export var Node_Gap_Distance: float = 10 #distance gap between the Edge and the Node

func Setup():
	var Node1_Position = Destination_Node1.position + (Destination_Node1.size/2)
	var Node2_Position = Destination_Node2.position + (Destination_Node2.size/2)
	var Node_Width = Destination_Node1.size.x 
	size = Vector2((Node1_Position - Node2_Position).length() - (Node_Width + Node_Gap_Distance), 10)
	pivot_offset = size/2
	position = (Node1_Position + Node2_Position) / 2 - (size/2)
	rotation = (Node1_Position - Node2_Position).angle()

func _process(delta ):
	pass
