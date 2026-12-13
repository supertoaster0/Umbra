extends Node

const TEXT = [
	"Long ago... \n[space] to continue",
	"the Sun would bring warmth and life to the world.",
	"That is until one fateful night, it shattered in 3, scattering across the land.",
	"An eternal night reigned across the earth, and in its neverending depths conjured untold terrors...",
	"Darkness consumed all, and Humanity was on the brink of extinction.",
	"However, they still cling to hope",
	"A hope for someone to bring back the light",
	"Their collective wishes and desires formed a single being...",
	"You.\nA living lantern, carrying the last spark of humanity's wish.",
	"A being formed with one purpose: to bring back light to the world that was enshrouded in darkness.",
	"Reunite the 3 shards and return the Sun to its former glory...",
	"But beware, amongst the twisting halls of shadows hides formidable foes you'll need to defeat",
	"Good luck",
]
var index := 0
var char_timer := 0.0

func _ready() -> void:
	$Skip.visible_characters = -1

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("attack"):
		index += 1
		if index == TEXT.size():
			get_tree().change_scene_to_file("res://Scenes/ui_scenes/mainmenu.tscn")
		else:
			$Display.visible_characters = 0
			$Display.text = TEXT[index]
	if event.is_action_pressed("escape"):
		get_tree().change_scene_to_file("res://Scenes/ui_scenes/mainmenu.tscn")
			
func _process(delta: float) -> void:
	char_timer += delta
	if char_timer >= 0.02:
		if $Display.visible_characters < len(TEXT[index]):
			SfxManager.play_sound("click")
			$Display.visible_characters += 1
			char_timer = 0.0
