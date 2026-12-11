extends Control

var time = 3
var can_skip = false

var starting_text = "The world has fallen into neverending darkness, and humanity is close to ending, yet some humans keep holding out hope."
var text1 = "Their collective wish and desire to be saved forms a simple being: a lantern – the last of the mortals’ aspiration for salvation."
var text2 = "A being formed with one purpose: to bring back light to the world that was enshrouded in darkness."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$RichTextLabel.text = starting_text
	$RichTextLabel.visible_ratio = 0.0
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property(
		$RichTextLabel,
		"visible_ratio",
		1.0,
		time
	)
func _process(delta: float) -> void:
	if can_skip:
		if Input.is_action_just_pressed("skip"):
			if $RichTextLabel.text == starting_text:
				$Label.visible = false
				$RichTextLabel.text = text1
				write()
			elif $RichTextLabel.text == text1:
				$RichTextLabel.text = text2
				write()
			elif $RichTextLabel.text == text2:
				get_tree().change_scene_to_file("res://Scenes/ui_scenes/mainmenu.tscn")
		
	
func write():
	$RichTextLabel.visible_ratio = 0.0
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property(
		$RichTextLabel,
		"visible_ratio",
		1.0,
		time)
		
func _on_timer_timeout() -> void:
	$Label/AnimationPlayer.play("fade")
func _on_label_potato() -> void:
	can_skip = true
