extends RigidBody2D

@export var fall_limit: float = 1200.0

func _process(_delta):
	if global_position.y > fall_limit:
		print("Pesawat jatuh! Mengulang level...")
		get_tree().reload_current_scene()
