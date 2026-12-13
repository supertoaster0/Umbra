extends Node

const TEXT = [
	"...",
	"Seems you have successfully obtained the 3 fragments",
	"The world is back to normal..",
	"Bright and hopeful like it was years ago.",
	"Thank you, dear lantern...",
	"For lifting the curse of the dark and for fighting off all the wretched creatures",
	"Farewell, little one."
	
]
var index := 0
var char_timer := 0.0

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("attack"):
		index += 1
		if index == TEXT.size():
			get_tree().change_scene_to_file("res://Scenes/ui_scenes/win.tscn")
		else:
			$Display.visible_characters = 0
			$Display.text = TEXT[index]

func _process(delta: float) -> void:
	char_timer += delta
	if char_timer >= 0.02:
		if $Display.visible_characters < len(TEXT[index]):
			SfxManager.play_sound("click")
			$Display.visible_characters += 1
			char_timer = 0.0
