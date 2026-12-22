extends Piece
class_name ButtonSetPlace

var texture:Texture
var allyName:String
var allyCost:int

func change_tile(new_tile:Tile):
	tile = new_tile
	reparent(tile)
	position = tileOffset
	GlobalAnims.jump($Sprite2D)

func pressed_move(direction):
	var new_position:Vector3 = tile.coordinates + GlobalBoard.get("dir"+direction)
	if tile.get_board().get_tile(new_position.x,new_position.y,new_position.z):
		var new_tile:Tile = tile.get_board().get_tile(new_position.x,new_position.y,new_position.z)
		change_tile(new_tile)

func pressed_rotate(action):
	if action=="Rotate":
		GlobalBoard.dirDirections.find(direction)
		direction = GlobalBoard.dirDirections[GlobalBoard.dirDirections.find(direction) - 3]
		$Sprite2D.flip_h = not $Sprite2D.flip_h

func pressed_accept(action):
	if action=="Accept":
		if tile.allyCanOccupy and not tile.isOccupied:
			tile.get_board().update_energy(-allyCost)
			tile.add_piece(allyName)
			queue_free()

func pressed_cancel(action):
	if action=="Cancel":
		queue_free()

func _ready() -> void:
	tile = get_parent()
	position = tileOffset
	for hbox in $ButtonSetPanel/ButtonSetVBox/MovementVBox.get_children():
		for i in hbox.get_children():
			i.pressed_place.connect(pressed_move)
	$ButtonSetPanel/ButtonSetVBox/TopHBox/RotateButton.pressed_place.connect(pressed_rotate)
	$ButtonSetPanel/ButtonSetVBox/BottomHBox/AcceptButton.pressed_place.connect(pressed_accept)
	$ButtonSetPanel/ButtonSetVBox/BottomHBox/CancelButton.pressed_place.connect(pressed_cancel)
	print(allyCost)
	print(allyName)

func _process(delta: float) -> void:
	pass
