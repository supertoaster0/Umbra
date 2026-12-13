extends Node


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/ui_scenes/mainmenu.tscn")


func _on_return_pressed() -> void:
	GAME.reset()
	GAME.next_level()
