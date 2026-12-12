extends Control

func _ready() -> void:
	$backtomenu/AnimationPlayer.play("fade")

func _on_button_pressed() -> void:
	GAME.reset()
	get_tree().change_scene_to_file("res://Rooms/level1.tscn")
