extends Enemy

const SPEED = 100
var sine_timer := 0.0
var finish_appear_anim = false
var direction = 0
var state = "idle"

func _ready() -> void:
	health = 3
	knockback_magnitude = 50
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	$AnimatedSprite2D.position.y = -position.y - 120
	tween.tween_property($AnimatedSprite2D, "position", Vector2(0, -14.0), 0.6).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var shadowtween = get_tree().create_tween()
	$Shadow.scale = Vector2(0.1, 0.1)
	shadowtween.tween_property($Shadow, "scale", Vector2(2, 2), 0.6).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
	$spores/PlayerCollider/CollisionShape2D.disabled = true

func explode():
	$spores.position = position
	state = "exploding"
	$AnimatedSprite2D.play("exploding")
	$explosionTimer.start()

func _process(delta: float) -> void:
	if finish_appear_anim:
		sine_timer += delta
		$AnimatedSprite2D.position.y = sin(sine_timer * 6) * 8 - 16.0

func lose_health(damage):
	super(damage)
	if state != "exploding":
		explode()
		print(state)
	state = "hurt"

func _physics_process(delta: float) -> void:
	
	if state == "move":
		look_at_player()
		var delta_x = cos(deg_to_rad(direction))
		var delta_y = sin(deg_to_rad(direction))
		
		linear_velocity = Vector2(delta_x * SPEED, delta_y * SPEED)
	elif state == "exploding":
		freeze = true

func look_at_player():
	direction = atan2((global_position.y - Player.position.y), (global_position.x - Player.position.x))
	direction = 180 + round((direction * 180/PI))


func _on_init_timer_timeout() -> void:
	finish_appear_anim = true
	$CollisionShape2D.disabled = false
	if state != "exploding":
		state = "move"


func _on_hurt_timer_timeout() -> void:
	if state != "exploding":
		state = "move"

func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player:
		look_towards(body.global_position)
		body.velocity = Vector2(cos(deg_to_rad(angle)) * 1500, sin(deg_to_rad(angle)) * 1500)
		body.lose_health(1)

func _on_explosion_timer_timeout() -> void:
	$spores.play("explode")
	SfxManager.play_sound("SPORES")
	$spores/AnimationPlayer.play("explodes")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	$AnimatedSprite2D.play("idle")
	state = "move"
	freeze = false
