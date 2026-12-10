extends Control

@onready var character = $"../"

#Unpauses the game
func _on_resume_pressed() -> void:
	character.pauseMenu()

#Goes back to level select
func _on_level_selection_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene's/level_selection.tscn")
	Engine.time_scale = 1

#Closes the game
func _on_quit_pressed() -> void:
	get_tree().quit()
