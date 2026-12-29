extends Node2D

func open_level_selection() -> void:
	get_tree().change_scene_to_file("res://02_scenes/03_levels/level_selection.tscn")
