extends Level

const possible_levels = [
	[
		".......",
		".......",
		"..###..",
		"...##..",
		"....#..",
		".......",
		".......",
	],
	[
		".......",
		".......",
		"...#...",
		"..###..",
		"..##...",
		".......",
		".......",
	],
]

func _ready() -> void:
	dungeonchamber = load("res://Scenes/tile_scenes/dungeon_chamber1.tscn")
	enemy_list = [
		[[2, 3], "wisp", "wisp",],
		[[3, 5], "mushroom", "wisp", "mushroom"],
		[[2, 4], "wisp", "wisp", "wisp", "mushroom"],
		[[4, 6], "wisp", "mushroom", "mushroom", "golem"],
		[[4, 5], "golem", "golem", "golem", "mushroom", "wisp"],
		[[3, 7], "wisp", "golem", "golem", "mushroom", "wisp", "wisp", "mushroom"],
	]
	GRID = possible_levels.pick_random()
	super()


func _on_init_timer_timeout() -> void:
	$InitialText/AnimationPlayer.play("fade")


func _on_music_finished() -> void:
	$music.play()
