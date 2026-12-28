extends TextureButton
class_name ButtonSelectLevel

@export var level:int

signal pressed_select(type:int)

func _on_pressed() -> void:
	pressed_select.emit(level)
	
func _ready() -> void:
	$Label.text = str(level)
