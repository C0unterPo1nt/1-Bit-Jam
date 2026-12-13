extends Node3D

@export_range(0.0, 5.0, 0.05) var anim_speed: float = 1.0:
	set(value):
		anim_speed = value
		if anim_player:
			anim_player.speed_scale = anim_speed

@onready var anim_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim_player.speed_scale = anim_speed
	anim_player.play("ArmatureAction", -1, 2)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
