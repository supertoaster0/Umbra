extends Level

const possible_levels = [
	[
		".......",
		"...#&..",
		".&.#...",
		".#####.",
		"...#...",
		"...##..",
		"....@..",
	],
	[
		"..&....",
		".##@...",
		".#.....",
		".###...",
		"...#...",
		"...#...",
		".&###..",
	],
	[
		"....#@.",
		"...##..",
		"...#...",
		"..####.",
		"..#..#.",
		"..##&#.",
		".......",
	],
	[
		"....#@.",
		".####..",
		"...#...",
		"...###.",
		"..&..#.",
		"..####&",
		"......#",
	],
]

#const possible_levels = [
	#[
		#".......",
		#".......",
		#".......",
		#"..@&&..",
		#".......",
		#".......",
		#".......",
	#],
#]

func _ready() -> void:
	dungeonchamber = load("res://Scenes/tile_scenes/dungeon_chamber3.tscn")
	enemy_list = ["spikey"]
	healing_room = preload("res://Scenes/tile_scenes/healing_room3.tscn")
	light_fragment = preload("res://Scenes/tile_scenes/light_fragment_room3.tscn")
	GRID = possible_levels.pick_random()
	GAME.current_level = 3
	super()
#["wisp", "goop", "wisp", "mushroom", "wisp", "goop", "goop", "golem"]

#["wisp", "goop", "wisp", "mushroom", "wisp", "goop", "goop", "golem"]

func _on_init_timer_timeout() -> void:
	$InitialText/AnimationPlayer.play("fade")


func _on_music_finished() -> void:
	$music.play()
