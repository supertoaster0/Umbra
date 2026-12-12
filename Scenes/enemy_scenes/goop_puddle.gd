extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var flipped_h = randi() % 2 == 0
	var flipped_v = randi() % 2 == 0
	$Sprite2D.flip_h = flipped_h
	$Sprite2D.flip_v = flipped_v
	$AnimationPlayer.play("fade")
	$Timer.start()

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		$AnimationPlayer.play("fade_out")
		body.lose_health(1)

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade_out":
		queue_free()

func _on_timer_timeout() -> void:
	$AnimationPlayer.play("fade_out")
