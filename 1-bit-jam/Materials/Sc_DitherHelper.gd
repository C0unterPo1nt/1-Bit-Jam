extends Node

@export var camera: Camera3D
@export var dither_rect: ColorRect
@export var dither_rect2: MeshInstance2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if not camera or not dither_rect or not dither_rect2:
		return
	dither_rect2.hide()
	var mat := dither_rect.material as ShaderMaterial
	var mat2 := dither_rect2.material as ShaderMaterial
	if mat and mat2:
		# if there was a way to get these in the shader i would. but godot is tupid
		mat.set_shader_parameter("cam_basis", camera.global_basis)
		mat2.set_shader_parameter("cam_basis", camera.global_basis)
		mat.set_shader_parameter("cam_fov", camera.fov)
		mat2.set_shader_parameter("cam_fov", camera.fov)
		# its apparently way faster to calculate these out here and pass to shader
		# instead of calculating them for every pixel in every frame

		# need a value that represents the angle of one side of the camera lens
		var cam_half_angle := tan(deg_to_rad(camera.fov * 0.5))
		mat.set_shader_parameter("cam_half_angle", cam_half_angle)
		mat2.set_shader_parameter("cam_half_angle", cam_half_angle)
		# view rectangle is set to full_rect so it only depends on camera aspect ratio
		var aspect_ratio: float = get_viewport().get_visible_rect().size.x / max(
			get_viewport().get_visible_rect().size.y,
			1.0,
		)
		mat.set_shader_parameter("cam_aspect_ratio", aspect_ratio)
		mat2.set_shader_parameter("cam_aspect_ratio", aspect_ratio)
