extends Control

var sine_timer := 0.0

func _ready() -> void:
	if SfxManager.menu_playing == false:
		SfxManager.play_sound("MENU_PLAY")
		SfxManager.menu_playing = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	sine_timer += delta
	$AnimatedSprite2D/lightcursor.texture_scale = sin(sine_timer * 2) * 0.1 + 1.1


func _on_start_game_pressed() -> void:
	get_tree().change_scene_to_file("res://Rooms/level1.tscn")

func _on_tutorial_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/ui_scenes/tutorial.tscn")

func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/credits.tscn")
