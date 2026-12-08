extends Node

@onready var Player: CharacterBody2D = $Hero
@onready var Camera: Camera2D = $Camera2D
var dungeonchamber = preload("res://Scenes/tile_scenes/dungeon_chamber.tscn")
var current_room = Vector2.ZERO
const GRID = [
	".......",
	"....#..",
	"...###.",
	"####...",
	"...#...",
	"...#...",
	".......",
]

func _ready() -> void:
	generate_rooms(7, 7)

func generate_rooms(base, height):
	for i in height:
		for j in base:
			if GRID[i][j] == "#" or GRID[i][j] == "x":
				var room = dungeonchamber.instantiate()
				room.position.x = (j - 3) * 1024
				room.position.y = (i - 3) * 896
				room.placement = Vector2(j, i)
				room.Player = Player
				add_child(room)

func _process(delta: float) -> void:
	if Player.position.x < current_room.x * 1024:
		current_room.x -= 1
	if Player.position.x > current_room.x * 1024 + 1024:
		current_room.x += 1
	if Player.position.y < current_room.y * 896:
		current_room.y -= 1
	if Player.position.y > current_room.y * 896 + 896:
		current_room.y += 1
	Camera.position.x = current_room.x * 1024 + 512.0
	Camera.position.y = current_room.y * 896 + 448.0


func _on_music_finished() -> void:
	$music.play()
