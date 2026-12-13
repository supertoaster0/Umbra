extends Control

var sine_timer := 0.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	sine_timer += delta
	$AnimatedSprite2D/lightcursor.texture_scale = sin(sine_timer * 2) * 0.1 + 1.1


func _on_start_game_pressed() -> void:
	get_tree().change_scene_to_file("res://Rooms/level1.tscn")

func _on_tutorial_pressed() -> void:
	print("tutorial")
