class_name DestinationNodeGoal
extends Node3D

signal player_reached_goal()

@export var location_name: String
@export var enemy: Enemy
@export var info_blurb: String

var active := false
var packet_rotation_speed := 0.7

@onready var goal_trigger = $GoalTrigger


func _ready() -> void:
	var packet_bob_tween = create_tween().set_loops(INF).set_ease(Tween.EASE_IN_OUT).set_trans(
		Tween.TRANS_SINE
	)
	packet_bob_tween.tween_property($PacketMesh, "position:y", 30, 2)
	packet_bob_tween.tween_property($PacketMesh, "position:y", 20, 2)


func _process(delta: float) -> void:
	animate_packet(delta)


func activate():
	$PacketMesh.show()
	active = true


func deactivate():
	$PacketMesh.hide()
	active = false


func _on_goal_trigger_body_entered(body):
	if body is Player:
		body.enter_location(self)
		if active:
			enemy.player_reached_node(self)
		deactivate()
		player_reached_goal.emit()
		


func _on_goal_trigger_body_exited(body: Node3D) -> void:
	if body is Player:
		body.leave_location()


func animate_packet(delta: float):
	$PacketMesh.rotation.y += delta * packet_rotation_speed
