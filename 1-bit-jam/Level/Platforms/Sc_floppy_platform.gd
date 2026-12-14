extends StaticBody3D


func _ready() -> void:
	var spin_tween = create_tween().set_loops(INF).set_trans(Tween.TRANS_LINEAR)
	spin_tween.tween_property(self, "rotation:y", 2 * PI, 20).from(0)
