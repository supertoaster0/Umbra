extends Area2D

var sine_timer := 0.0

func _process(delta: float) -> void:
	sine_timer += delta
	$Sprite2D.position.y = sin(sine_timer * 5) * 12 - 63.0

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		GAME.HEALTH = GAME.MAX_HEALTH
		$CPUParticles2D.emitting = true
		$CollisionShape2D.set_deferred("disabled", true)
		$Shadow.hide()
		$Sprite2D.hide()
		SfxManager.play_sound("heal")
		$Timer.start()
		print("tung")
		


func _on_timer_timeout() -> void:
	queue_free()
