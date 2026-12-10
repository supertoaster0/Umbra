extends Enemy

const SPEED = 200
var sine_timer := 0.0
var y_offset := 0.0
var finish_appear_anim = false
var direction = 0
var state = "idle"
var spores = preload("res://Scenes/enemy_scenes/spores.tscn")

func _ready() -> void:
	health = 3
	knockback_magnitude = 50
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	$AnimatedSprite2D.position.y = -position.y - 120
	tween.tween_property($AnimatedSprite2D, "position", Vector2(0, -44.0), 0.6).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var shadowtween = get_tree().create_tween()
	$Shadow.scale = Vector2(0.1, 0.1)
	shadowtween.tween_property($Shadow, "scale", Vector2(3.0, 3.0), 0.6).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)

func explode():
	state = "exploding"
	$AnimatedSprite2D.play("exploding")
	$explosionTimer.start()

func _process(delta: float) -> void:
	if finish_appear_anim and state == "move":
		sine_timer += delta
		y_offset = -abs(sin(sine_timer * 6) * 70)
		$AnimatedSprite2D.position.y = y_offset - 44.0
		if sine_timer >= 0.5:
			sine_timer = 0
			state = "idle"
			$JumpTimer.start()
	if Player.position.x > position.x:
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false

func lose_health(damage):
	if state == "idle":
		super(damage)
		if state != "exploding":
			explode()
			print(state)

func _physics_process(delta: float) -> void:
	if state == "move":
		var delta_x = cos(deg_to_rad(direction))
		var delta_y = sin(deg_to_rad(direction))
			
		linear_velocity = Vector2(delta_x * SPEED, delta_y * SPEED)
	elif state == "idle":
		look_at_player()

func look_at_player():
	direction = atan2((global_position.y - Player.position.y), (global_position.x - Player.position.x))
	direction = 180 + round((direction * 180/PI))


func _on_init_timer_timeout() -> void:
	finish_appear_anim = true
	$CollisionShape2D.disabled = false
	state = "idle"
	$JumpTimer.start()

func _on_hurt_timer_timeout() -> void:
	state = "idle"


func _on_explosion_timer_timeout() -> void:
	SfxManager.play_sound("SPORES")
	var cloud = spores.instantiate()
	cloud.position = position
	$"..".add_child(cloud)
	$AnimatedSprite2D.play("idle")
	state = "move"


func _on_jump_timer_timeout() -> void:
	state = "move"
