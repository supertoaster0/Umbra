extends Level

const possible_levels = [
	[
		".......",
		"....###",
		"...##.@",
		"...#...",
		"..##...",
		"..#.&..",
		".$###..",
	],
	[
		".......",
		".#&....",
		".#.....",
		".###...",
		".#.##..",
		".&..#..",
		"....##@",
	],
	[
		".......",
		".#&....",
		".#.....",
		".####..",
		"....#..",
		"..@.#..",
		"..###..",
	],
	[
		".......",
		"....&#.",
		".&...#.",
		".#####.",
		"...#...",
		"...##@.",
		".......",
	],
]

func _ready() -> void:
	dungeonchamber = load("res://Scenes/tile_scenes/dungeon_chamber1.tscn")
	enemy_list = ["wisp"]
	light_fragment = preload("res://Scenes/tile_scenes/light_fragment_room1.tscn")
	GRID = possible_levels.pick_random()
	super()

#["wisp", "mushroom",  "wisp", "mushroom", "golem", "wisp", "golem"]

func _on_init_timer_timeout() -> void:
	$InitialText/AnimationPlayer.play("fade")


func _on_music_finished() -> void:
	$music.play()
