extends Node2D
class_name BaseLevel

var currentTurn: int = 1

@onready var board: Board = $Board
@onready var levelUI: LevelUI = $Board/LevelUI

enum phase {SELECTION, ALLY, ENEMY}
var currentPhase: phase = phase.SELECTION


func _ready() -> void:
	board.get_tile(0,0,0).add_piece("tower")
	levelUI.turnDisplay.text = str(currentTurn)
	print("TURNO: "+str(currentTurn))
	board.spawn_by_turn(currentTurn-1)
	activate_selection_ui()

func activate_selection_ui():
	currentPhase = phase.SELECTION
	print("SELECTION PHASE")
	levelUI.finishButton.visible = true
	levelUI.selection_finished.connect(desactivate_selection_ui)

func desactivate_selection_ui():
	levelUI.finishButton.visible = false
	move_allies()

func move_allies():
	currentPhase = phase.ALLY
	print("ALLY TURN")
	for tile in board.get_children():
		for child in tile.get_children():
			if child is Piece:
				if child.isAlly:
					child.attack()
					await get_tree().create_timer(Global.movementCadence).timeout
	move_enemies()

func move_enemies():
	currentPhase = phase.ENEMY
	print("ENEMY TURN")
	for tile in board.get_children():
		for child in tile.get_children():
			if child is Piece:
				if !child.isAlly:
					child.move()
					child.attack()
					await get_tree().create_timer(Global.movementCadence).timeout
	next_turn()

func next_turn():
	board.update_energy(3)
	currentTurn += 1
	levelUI.turnDisplay.text = str(currentTurn)
	print("TURNO: "+str(currentTurn))
	board.spawn_by_turn(currentTurn-1)
	activate_selection_ui()

func _process(_delta: float) -> void:
	#this could be useful to change things visually according to the current phase
	#right now, just change a flat color in the background for reference and debugging
	#match currentPhase:
		#phase.SELECTION:
			#pass
		#phase.ALLY:
			#pass
		#phase.ENEMY:
			#pass
	pass
