extends Node

var current_level = 0
var level_unlocked = 1
var max_level = 4

func _unlock_level(level_to_unlock: int) -> void:
	if level_to_unlock > level_unlocked:
		level_unlocked = level_to_unlock

func _load_level(level_to_load: int) -> String:
	if level_to_load > max_level:
		return str("res://Scene's/Title Screen.tscn")
	return str("res://levels/",level_to_load,".tscn")
	
