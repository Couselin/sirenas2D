extends TextureButton
class_name ButtonGeneric

@export var text:String
signal pressed_action()

func _on_pressed() -> void:
	pressed_action.emit()
	
func _ready() -> void:
	$Label.text = str(text)
