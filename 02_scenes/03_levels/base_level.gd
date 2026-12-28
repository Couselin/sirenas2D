extends Node2D
class_name BaseLevel

var currentTurn: int = 1

@export var initialEnergy: int = 100

@onready var board: Board = $Board
@onready var levelUI: LevelUI = $Board/LevelUI
@onready var filter: ColorRect = $ColorRect

enum phase {SELECTION, ALLY, ENEMY}
var currentPhase: phase = phase.SELECTION


func _ready() -> void:
	board.update_energy(initialEnergy-100)
	board.get_tile(0,0,0).add_piece("tower")
	# it's -100 because that's the default in the board, 
	# but i think we should make it 0 and set a diferent amount of energy 
	# depending on the level
	levelUI.turnDisplay.text = str(currentTurn)
	print("TURNO: "+str(currentTurn))
	board.spawn_by_turn(currentTurn-1)
	activate_selection_ui()
	pass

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
					child.move()
					child.attack()
					await get_tree().create_timer(1).timeout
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
					await get_tree().create_timer(1).timeout
	next_turn()

func next_turn():
	board.update_energy(10)
	currentTurn += 1
	levelUI.turnDisplay.text = str(currentTurn)
	print("TURNO: "+str(currentTurn))
	board.spawn_by_turn(currentTurn-1)
	activate_selection_ui()

func _process(_delta: float) -> void:
	#this could be useful to change things visually according to the current phase
	#right now, just change a flat color in the background for reference and debugging
	match currentPhase:
		phase.SELECTION:
			filter.color = Color(0,0,0,0)
		phase.ALLY:
			filter.color = Color(0,0,1,0.3)
		phase.ENEMY:
			filter.color = Color(1,0,0,0.3)
	pass
