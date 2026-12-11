extends Control

var up = 450
var down = 670

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$lightcursor.global_position = get_global_mouse_position()
	var yposition = get_global_mouse_position().y
	if yposition <= up:
		$head/AnimationPlayer.play("look_up")
	elif yposition >= down:
		$head/AnimationPlayer.play("look_down")
	else:
		$head/AnimationPlayer.play("look_front")

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Rooms/level1.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
