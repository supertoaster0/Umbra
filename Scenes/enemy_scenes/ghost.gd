extends Enemy

var sine_timer := 0.0
var finish_appear_anim = false
var target_pos = Vector2.ZERO
var orb = preload("res://Scenes/enemy_scenes/ghost_orb.tscn")
var state = "idle"

func _ready() -> void:
	health = 3
	knockback_magnitude = 200
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	$AnimatedSprite2D.position.y = -position.y - 120
	tween.tween_property($AnimatedSprite2D, "position", Vector2(0, -38.0), 0.6).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var shadowtween = get_tree().create_tween()
	$Shadow.scale = Vector2(0.1, 0.1)
	shadowtween.tween_property($Shadow, "scale", Vector2(2, 2), 0.6).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)

func _process(delta: float) -> void:
	if finish_appear_anim:
		sine_timer += delta
		$AnimatedSprite2D.position.y = sin(sine_timer * 3) * 8 - 46.0

func lose_health(damage):
	if state == "idle":
		super(damage)
		$AnimatedSprite2D/AnimationPlayer.play("flicker")

func _on_init_timer_timeout() -> void:
	finish_appear_anim = true
	$CollisionShape2D.disabled = false
	$IdleTimer.start()
	state = "idle"


func _on_idle_timer_timeout() -> void:
	target_pos = Vector2(randi_range(240, 715), randi_range(340, 715))
	$AnimatedSprite2D.hide()
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	tween.tween_property(self, "position", target_pos, 1).set_trans(Tween.TRANS_CIRC)
	state = "fade"
	$Appear.position = position
	$Appear.position.y -= 41.0
	$Appear.emitting = true
	$TeleportTimer.start()


func _on_teleport_timer_timeout() -> void:
	$AnimatedSprite2D.show()
	$CollisionShape2D.disabled = false
	$IdleTimer.start()
	$Appear.position = position
	$Appear.position.y -= 41.0
	$Appear.emitting = true
	shoot()
	state = "idle"

func shoot():
	await get_tree().create_timer(0.2).timeout
	SfxManager.play_sound("GHOST")
	var bullet = orb.instantiate()
	bullet.position = position
	bullet.Player = Player
	$"..".add_child(bullet)
