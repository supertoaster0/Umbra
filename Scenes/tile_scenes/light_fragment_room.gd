extends DungeonChamber

var sine_timer := 0.0
var gravity = 2100
var start_fall = false

func _ready() -> void:
	get_neighbors()
	refresh_doors()

func _process(delta: float) -> void:
	sine_timer += delta
	$LightFragment/Sprite2D.position.y = sin(sine_timer * 5) * 12 + 458.0
	if start_fall:
		Player.velocity.y += gravity * delta

func _on_light_fragment_body_entered(body: Node2D) -> void:
	if body is Player:
		SfxManager.play_sound("FRAGMENT")
		$LightFragment/Sprite2D.hide()
		$LightFragment/CollisionShape2D.hide()
		$"OPEN DUNGEON".hide()
		$WallCollisions.queue_free()
		$CPUParticles2D.emitting = true
		start_fall = true
		Player.velocity.x = 0
		Player.can_move = false
		Player.anim_sprite.play("front_idle")
		GAME.current_level += 1
		get_parent().found_exit = true
		$ChangeTimer.start()


func _on_change_timer_timeout() -> void:
	GAME.next_level()
