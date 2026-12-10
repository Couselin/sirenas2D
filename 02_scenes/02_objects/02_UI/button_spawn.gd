extends TextureButton
class_name ButtonSpawn

@export var pieceName:String
signal pressed_spawn(type:String)

func _on_pressed() -> void:
	pressed_spawn.emit(pieceName)
