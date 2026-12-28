extends Control
class_name LevelUI

var availableAllys:int = 3
var buttons:Array[ButtonSpawn] = []
@onready var turnDisplay:Label = $CanvasLayer/TurnPanel/TurnDisplay
@onready var energyDisplay:Label = $CanvasLayer/EnergyMargin/EnergyDisplay
@onready var finishButton: Button = $CanvasLayer/FinishButton

signal selection_finished

func _ready() -> void:
	finishButton.visible = false
	pass

func update_energy(energy:int):
	energyDisplay.text = "Energy: " + str(energy)

func update_data(turn:int, energy:int):
	turnDisplay.text = str(turn)
	energyDisplay.text = "Energy: " + str(energy)

func setup_UI(available:int):
	availableAllys = available
	for i in range($CanvasLayer/SpawnMargin/SpawnPanel/SpawnVBox.get_child_count()):
		var button:ButtonSpawn = $CanvasLayer/SpawnMargin/SpawnPanel/SpawnVBox.get_child(i)
		if i >= availableAllys:
			button.disabled = true
		else:
			buttons.append(button)


func _on_finish_button_pressed() -> void:
	selection_finished.emit()
