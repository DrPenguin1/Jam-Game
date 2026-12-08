extends Sprite2D

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if body.is_in_group("player"):
		Levelmanager.current_level += 1
		Levelmanager._unlock_level(Levelmanager.current_level)
		var level_to_load: String = Levelmanager._load_level(Levelmanager.current_level)
		if level_to_load == "":
			return
		get_tree().call_deffered("change_scene_to_file", level_to_load)
