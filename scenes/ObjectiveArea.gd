extends Area2D

func _on_ObjectiveArea_body_entered(body: Node2D):
	if body.name == "BlueShip" or body.name == "GreenShip":
		print("Reached objective! Pindah ke Level 2...")
		
		get_tree().change_scene_to_file("res://scenes/lv_2.tscn")
