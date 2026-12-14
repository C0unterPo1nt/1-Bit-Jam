extends Control

@onready var hud_glyph = $"Hud Glyph"
@onready var map_labels = $"Map Labels"
@export var destination_label: Control
@export var glyphs: Control


func _ready() -> void:
	scale = Vector2(4, 4)


func _process(delta):
	if Input.is_action_just_pressed("minimap"):
		visible = true
		destination_label.position.x += 370
		glyphs.visible = false
	if Input.is_action_just_released("minimap"):
		visible = false
		destination_label.position.x -= 370
		glyphs.visible = true
