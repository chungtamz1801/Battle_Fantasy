extends Button

func _pressed() -> void:
	get_tree().change_scene_to_file("res://layout/start_menu.tscn")
