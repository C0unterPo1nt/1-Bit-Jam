extends Control

@onready var hud_glyph = $"Hud Glyph"
@onready var map_labels = $"Map Labels"

func _process(delta):
	if Input.is_action_just_pressed("minimap"):
		scale = Vector2(4,4)
		hud_glyph.visible = false
		map_labels.visible = true
	if Input.is_action_just_released("minimap"):
		scale = Vector2(1,1)
		hud_glyph.visible = true
		map_labels.visible = false
