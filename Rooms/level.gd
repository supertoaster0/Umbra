extends Node
class_name Level

@onready var Player: CharacterBody2D = $Hero
@onready var Camera: Camera2D = $Camera2D
var dungeonchamber : Resource
var light_fragment : Resource
var healing_room : Resource

var current_room = Vector2.ZERO
var GRID = [
	".......",
	".......",
	".......",
	".......",
	".......",
	".......",
	".......",
]
var enemy_list = []
var current_room_index = 0
var found_exit = false

func _ready() -> void:
	SfxManager.play_sound("MENU_STOP")
	GAME.reset()
	generate_rooms(7, 7)

func generate_rooms(base, height):
	for i in height:
		for j in base:
			if GRID[i][j] == "#":
				var room = dungeonchamber.instantiate()
				room.position.x = (j - 3) * 960
				room.position.y = (i - 3) * 960
				room.placement = Vector2(j, i)
				room.Player = Player
				add_child(room)
			elif GRID[i][j] == "@":
				var room = light_fragment.instantiate()
				room.position.x = (j - 3) * 960
				room.position.y = (i - 3) * 960
				room.placement = Vector2(j, i)
				room.Player = Player
				add_child(room)
			elif GRID[i][j] == "&":
				var room = healing_room.instantiate()
				room.position.x = (j - 3) * 960
				room.position.y = (i - 3) * 960
				room.placement = Vector2(j, i)
				room.Player = Player
				add_child(room)

func _process(delta: float) -> void:
	if Player.position.x < current_room.x * 960:
		current_room.x -= 1
	if Player.position.x > current_room.x * 960 + 960:
		current_room.x += 1
	if Player.position.y < current_room.y * 960:
		current_room.y -= 1
	if Player.position.y > current_room.y * 960 + 960:
		current_room.y += 1
	if not found_exit:
		Camera.position.x = current_room.x * 960 + 480.0
		Camera.position.y = current_room.y * 960 + 480.0
