extends Node2D
class_name Tile

@export var coordinates:Vector3
var isOccupied:bool = false
var allyCanOccupy:bool = false

func highlight(on:bool):
	if on:
		$Sprite2D.modulate = Color(0.5,0.8,0.8,1)
	else:
		$Sprite2D.modulate = Color(1,1,1,1)

func highlight_evil(on:bool):
	if on:
		$Sprite2D.modulate = Color(0.926, 0.355, 0.357, 1.0)
	else:
		$Sprite2D.modulate = Color(1,1,1,1)

func attempt_add_piece(piece,cost,texture):
	var buttonSetRef = load("res://02_scenes/02_objects/02_UI/buttonSet_place.tscn")
	var newButtonSet = buttonSetRef.instantiate() as ButtonSetPlace
	newButtonSet.allyName = piece
	newButtonSet.allyCost = cost
	if texture:
		newButtonSet.texture = texture
	add_child(newButtonSet)

func add_piece(piece):
	var pieceRef = load("res://02_scenes/01_characters_props/piece_"+piece+".tscn")
	var newPiece = pieceRef.instantiate() as Piece
	add_child(newPiece)

func get_piece():
	if isOccupied:
		for i in get_children():
			if i is Piece:
				return i
	return false

func get_board():
	var board:Board = get_parent()
	return board

func _ready() -> void:
	highlight_evil(true)	#delete later
	pass

func _process(delta: float) -> void:
	pass
