extends Node2D


func open_level(level:int):
	get_tree().change_scene_to_file("res://02_scenes/03_levels/level0"+str(level)+".tscn")

func return_to_start() -> void:
	get_tree().change_scene_to_file("res://02_scenes/03_levels/start.tscn")

func _ready() -> void:
	for hbox in $CanvasLayer/MarginContainer/PanelContainer/VBoxContainer.get_children():
		for i in hbox.get_children():
			i.pressed_select.connect(open_level)
