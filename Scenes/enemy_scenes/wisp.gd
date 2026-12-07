extends Enemy

var sine_timer := 0.0
var finish_appear_anim = false

func _ready() -> void:
	health = 3
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	$AnimatedSprite2D.position.y = -position.y - 120
	tween.tween_property($AnimatedSprite2D, "position", Vector2(0, -14.0), 0.6).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var shadowtween = get_tree().create_tween()
	$Shadow.scale = Vector2(0.1, 0.1)
	shadowtween.tween_property($Shadow, "scale", Vector2(2, 2), 0.6).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
	

func _process(delta: float) -> void:
	if finish_appear_anim:
		sine_timer += delta
		$AnimatedSprite2D.position.y = sin(sine_timer * 6) * 8 - 16.0

func lose_health(damage):
	super(damage)
	$AnimatedSprite2D/AnimationPlayer.play("flicker")


func _on_init_timer_timeout() -> void:
	finish_appear_anim = true
	$CollisionShape2D.disabled = false
