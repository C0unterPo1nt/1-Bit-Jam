extends RigidBody3D

var aggression = 0

@export var target: Player



func _ready():
	pass

func _physics_process(delta):
	if linear_velocity.length() < 0.1:
		var target_direction = (target.position - position).normalized()
		apply_impulse(target_direction * (15+aggression))
	


func _on_body_entered(body):
	if body is Player:
		print("Gameover")
