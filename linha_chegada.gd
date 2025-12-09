extends Area2D

func _on_body_entered(body):
	print("Colidiu com:", body.name)
	if body.is_in_group("player"):
		get_tree().change_scene_to_file("res://levels/fase_2.tscn")
