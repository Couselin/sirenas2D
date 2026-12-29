extends Node2D
class_name Board

@export var boardRadius: int = 0
@onready var tileRef = preload("res://02_scenes/02_objects/01_board/tile.tscn")
const tileSize = Vector2(124,174)

@export var levelDataFile: String
var levelData: Array = []

var tiles: Array[Tile] = []

@onready var levelUI:LevelUI = $LevelUI
@export var availableAllys:int = 3

var energy: int = 7
var max_energy: int = 10

func create_board():
	for i in range(-boardRadius,boardRadius+1):
		for j in range(-boardRadius,boardRadius+1):
			for k in range(-boardRadius,boardRadius+1):
				if i + j + k == 0:
					create_tile(i,j,k)
	for i in GlobalBoard.tiles_in_range(Vector3(0,0,0),boardRadius-1):
		get_tile(i.x,i.y,i.z).allyCanOccupy = true
		get_tile(i.x,i.y,i.z).highlight_evil(false)	#delete later

func create_tile(x:int,y:int,z:int):
	var newTile = tileRef.instantiate() as Tile
	newTile.position.x = (2 * y + x) * tileSize.x
	newTile.position.y = x * tileSize.y 
	newTile.coordinates = Vector3(x,y,z)
	add_child(newTile)
	tiles.append(newTile)

func get_tile(x:int,y:int,z:int):
	for i in tiles:
		if i.coordinates == Vector3(x,y,z):
			return i
	return false

func set_zoom():
	var zoom:float = get_viewport_rect().size.y / (tileSize.y * (boardRadius + 1) * 2)
	$Camera2D.zoom = Vector2(zoom,zoom)

func read_data():
	var file = FileAccess.open(levelDataFile, FileAccess.READ)
	
	if not file:
		print("Error opening file")
		return
	
	while !file.eof_reached():
		var line = file.get_csv_line()
		var brokenLine: Array = []
		for i in line[0].split(";"):
			brokenLine.append(i)
		if brokenLine.size() == 1:
			file.close()
			return
		if levelData:
			if levelData.size() == int(brokenLine[0]) + 1:
				levelData[-1].append([brokenLine[1],Vector3(int(brokenLine[2]),int(brokenLine[3]),int(brokenLine[4]))])
			elif levelData.size() == int(brokenLine[0]):
				levelData.append([[brokenLine[1],Vector3(int(brokenLine[2]),int(brokenLine[3]),int(brokenLine[4]))]])
			else:
				while levelData.size() != int(brokenLine[0]):
					levelData.append([])
				levelData.append([[brokenLine[1],Vector3(int(brokenLine[2]),int(brokenLine[3]),int(brokenLine[4]))]])
		else:
			levelData.append([[brokenLine[1],Vector3(int(brokenLine[2]),int(brokenLine[3]),int(brokenLine[4]))]])

func spawn_by_turn(turn:int):
	if turn < levelData.size():
		var turnContent = levelData[turn]
		for i in turnContent:
			var tile:Tile = get_tile(i[1].x, i[1].y, i[1].z)
			if not tile.isOccupied:
				tile.add_piece(i[0])

func attempt_spawn(ally:String):
	var allyScene: PackedScene = load("res://02_scenes/01_characters_props/piece_"+ally+".tscn")
	var cost
	var texture
	if allyScene._bundled.names.find("texture") > 1:
		texture = allyScene._bundled.variants[allyScene._bundled.names.find("sprite")]
	if allyScene._bundled.names.find("cost") > 1:
		cost = allyScene._bundled.variants[allyScene._bundled.names.find("cost")]
	else:
		return
	if energy >= cost:
		get_tile(0,0,0).attempt_add_piece(ally,cost,texture)
	else:
		return

func update_energy(modifier:int):
	energy += modifier
	if energy < 0:
		energy = 0
	elif energy > max_energy:
		energy = max_energy
	levelUI.update_energy(energy)

func _ready() -> void:
	create_board()
	levelUI.setup_UI(availableAllys)
	set_zoom()
	read_data()
	levelUI.update_data(1,energy)
	for i in levelUI.buttons:
		i.pressed_spawn.connect(attempt_spawn)

func _process(_delta: float) -> void:
	pass
