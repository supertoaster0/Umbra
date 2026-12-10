extends Level

const possible_levels = [
	[
		".......",
		".......",
		".......",
		"...#...",
		".......",
		".......",
		".......",
	],
]

func _ready() -> void:
	dungeonchamber = load("res://Scenes/tile_scenes/dungeon_chamber2.tscn")
	enemy_list = [
		[[2, 3], "wisp", "wisp",],
	]
	GRID = possible_levels.pick_random()
	super()


func _on_init_timer_timeout() -> void:
	$InitialText/AnimationPlayer.play("fade")


func _on_music_finished() -> void:
	$music.play()
