extends TextureButton
class_name ButtonPlace

@export var action:String

@export var icon:Texture:
	set(value):
		if not is_node_ready():
			await ready
		icon = value
		$Icon.texture = value

signal pressed_place(type:String)

func _on_pressed() -> void:
	pressed_place.emit(action)

func _ready() -> void:
	$Icon.texture = icon
