extends Node

# just need one
@export var camera_ref: Camera3D
@export var player_ref: CharacterBody3D

@onready var dither_rect: ColorRect = self.get_node("PostProcessCanvas/PostProcessLayer")
@onready var dither_rect2: MeshInstance3D = self.get_node("EditorPostProcessingPreview")

var camera: Camera3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	dither_rect2.hide()

	# Exit early if stuff isnt in the tree
	if not (camera_ref or player_ref) or not dither_rect:
		print("PostProcessing not ready...")
		print(camera_ref)
		print(player_ref)
		print(dither_rect)
		return

	if camera_ref:
		camera = camera_ref
	elif player_ref:
		camera = player_ref.get_node("./Camera3D")
	else:
		print("No camera set")

	var mat := dither_rect.material as ShaderMaterial
	if mat:
		# if there was a way to get these in the shader i would. but godot is tupid
		mat.set_shader_parameter("cam_basis", camera.global_basis)
		mat.set_shader_parameter("cam_fov", camera.fov)
		# its apparently way faster to calculate these out here and pass to shader
		# instead of calculating them for every pixel in every frame

		# need a value that represents the angle of one side of the camera lens
		var cam_half_angle := tan(deg_to_rad(camera.fov * 0.5))
		mat.set_shader_parameter("cam_half_angle", cam_half_angle)
		# view rectangle is set to full_rect so it only depends on camera aspect ratio
		var aspect_ratio: float = get_viewport().get_visible_rect().size.x / max(
			get_viewport().get_visible_rect().size.y,
			1.0,
		)
		mat.set_shader_parameter("cam_aspect_ratio", aspect_ratio)
	else:
		print("materials not ready")
