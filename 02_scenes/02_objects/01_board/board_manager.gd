extends Node

#level 1
var boardRadius_01 = 3
var boardContent_01 = [
	#before starting
	[
		["obstacle", Vector3(-2,2,0)],
		["obstacle", Vector3(1,-2,1)]
	],
	#turn 1
	[
		["enemy01", Vector3(0,3,-3)]
	],
	#turn 2
	[
		["enemy01", Vector3(0,3,-3)],
		["enemy01", Vector3(0,-3,3)]
	],
	#turn 3
	[
		
	],
	#turn 4
	[
		["enemy01", Vector3(3,-3,0)]
	],
]

#level 2
var boardRadius_02
var boardContent_02 = [
	
]

#level 3
var boardRadius_03
var boardContent_03 = [
	
]

#level 4
var boardRadius_04
var boardContent_04 = [
	
]

#level 5
var boardRadius_05
var boardContent_05 = [
	
]

var boardRadius = [boardRadius_01, boardRadius_02, boardRadius_03, boardRadius_04, boardRadius_05]
var boardContent = [boardContent_01, boardContent_02, boardContent_03, boardContent_04, boardContent_05]

var board:Board

func spawn_by_turn(level:int, turn:int):
	var turnContent = boardContent[level-1][turn]
	for i in turnContent:
		var tile:Tile = board.get_tile(i[1].x, i[1].y, i[1].z)
		if not tile.isOccupied:
			tile.add_piece(i[0])
