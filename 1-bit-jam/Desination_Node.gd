@tool
class_name Destination_Node
extends Button

@export_tool_button("Link_Nearby_Destinations") var Link_Action = Link_Target_Destinations

@export var Edge_Object_Reference:PackedScene = preload("res://Level_Edge.tscn") 
@export var Target_Destinations: Array[Button] = []
@export var Link_Tolerance = 300
@export var Existing_Destinations = []

func Link_Target_Destinations():
	for Minimap_Item in get_parent().get_children():
		if Minimap_Item is Destination_Node and Minimap_Item != self:
			if Minimap_Item.global_position.distance_to(global_position) < Link_Tolerance:
				Target_Destinations.append(Minimap_Item)
	for Current_Destination in Target_Destinations:
		if Existing_Destinations.has(Current_Destination):
			pass
		else:
			var New_Edge = Edge_Object_Reference.instantiate(PackedScene.GEN_EDIT_STATE_INSTANCE)
			if get_parent() != null:
				get_parent().add_child(New_Edge, true)
				New_Edge.owner = get_tree().edited_scene_root
			New_Edge.Destination_Node1 = self
			New_Edge.Destination_Node2 = Current_Destination
			New_Edge.Setup()
			Existing_Destinations.append(Current_Destination)
	Target_Destinations = []
