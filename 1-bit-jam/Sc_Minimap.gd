extends Control

@onready var hud_glyph = $"Hud Glyph"

func _process(delta):
	if Input.is_action_just_pressed("minimap"):
		if hud_glyph.visible:
			scale = Vector2(4,4)
			hud_glyph.visible = false
		else:
			scale = Vector2(1,1)
			hud_glyph.visible = true
