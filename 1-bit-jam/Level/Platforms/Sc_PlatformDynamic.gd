@tool
extends StaticBody3D

@export var size: Vector3 = Vector3(20.0, 2.0, 20.0):
	set(value):
		size = value
		_update_stuff()

@export var material: Material:
	set(value):
		material = value
		_update_stuff()

@onready var mesh_instance: MeshInstance3D = $MeshInstance3D
@onready var collision_shape: CollisionShape3D = $CollisionShape3D


func _ready() -> void:
	_update_stuff()


func _update_stuff() -> void:
	if not is_node_ready():
		return
	if mesh_instance:
		mesh_instance.mesh = BoxMesh.new()
		mesh_instance.mesh.size = size
	if collision_shape:
		collision_shape.shape = BoxShape3D.new()
		collision_shape.shape.size = size
	if mesh_instance:
		mesh_instance.material_override = material
