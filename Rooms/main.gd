extends Node

@onready var Player: CharacterBody2D = $Hero
@onready var Camera: Camera2D = $Camera2D
@onready var victory_text: Label = $VictoryText
var dungeonchamber = preload("res://Scenes/tile_scenes/dungeon_chamber1.tscn")
var current_room = Vector2.ZERO
const GRID = [
	".......",
	".......",
	"...#.#.",
	"..####.",
	"...##..",
	".......",
	".......",
]
const enemy_list = [
	[[2, 3], "wisp"],
	[[2, 3], "wisp", "wisp"],
	[[3, 5], "wisp", "mushroom"],
	[[4, 5], "wisp", "wisp", "wisp", "wisp"],
	[[2, 5], "wisp", "mushroom", "wisp", "golem"],
	[[3, 6], "wisp", "golem", "mushroom", "mushroom", "wisp",],
	[[2, 5], "mushroom", "golem", "mushroom", "golem"],
	[[2, 4], "wisp", "golem", "mushroom", "golem", "mushroom", "wisp", "wisp"],
]
var current_room_index = 0

func _ready() -> void:
	generate_rooms(7, 7)

func generate_rooms(base, height):
	for i in height:
		for j in base:
			if GRID[i][j] == "#" or GRID[i][j] == "x":
				var room = dungeonchamber.instantiate()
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
	Camera.position.x = current_room.x * 960 + 480.0
	Camera.position.y = current_room.y * 960 + 480.0
	victory_text.position.x = current_room.x * 960 + 113.0
	victory_text.position.y = current_room.y * 960 + 108.0
	
	if current_room_index == enemy_list.size():
		$VictoryText.show()


func _on_music_finished() -> void:
	$music.play()


func _on_init_timer_timeout() -> void:
	$InitialText/AnimationPlayer.play("fade")
