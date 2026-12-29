extends TextureButton
class_name ButtonSpawn

@export var pieceName:String

signal pressed_spawn(type:String)

func _on_pressed() -> void:
	GlobalAnims.press(self)
	pressed_spawn.emit(pieceName)
