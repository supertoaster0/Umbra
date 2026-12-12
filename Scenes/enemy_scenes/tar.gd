extends Enemy

const SPEED = 200
var finish_appear_anim = false
var state = "idle"
var sine_timer := 0.0
var y_offset = 0
var mini_tar = preload("res://Scenes/enemy_scenes/mini_tar.tscn")
var direction = 0

func _ready() -> void:
	health = 3
	knockback_magnitude = 500
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	$AnimatedSprite2D.position.y = -position.y - 120
	tween.tween_property($AnimatedSprite2D, "position", Vector2(0, -38.0), 0.6).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var shadowtween = get_tree().create_tween()
	$Shadow.scale = Vector2(0.1, 0.1)
	shadowtween.tween_property($Shadow, "scale", Vector2(3, 3), 0.6).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
	$PlayerCollider/CollisionShape2D.disabled = true
	

func lose_health(damage):
	super(damage)
	if health <= 0:
		for i in 2:
			spawn_child()
	state = "hurt"
	$AnimatedSprite2D/AnimationPlayer.play("flicker")
	$AnimatedSprite2D.play("Idle")
	$HurtTimer.start()

func _physics_process(delta: float) -> void:
	if state == "move":
		var delta_x = cos(deg_to_rad(direction))
		var delta_y = sin(deg_to_rad(direction))
			
		linear_velocity = Vector2(delta_x * SPEED, delta_y * SPEED)
	elif state == "idle":
		look_at_player()

func _on_init_timer_timeout() -> void:
	finish_appear_anim = true
	$CollisionShape2D.disabled = false
	$PlayerCollider/CollisionShape2D.disabled = false
	state = "move"


func _on_hurt_timer_timeout() -> void:
	$AnimatedSprite2D.play("Walk")
	state = "move"


func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player:
		look_towards(body.global_position)
		body.knockback(angle, 1500)
		body.lose_health(1)

func spawn_child():
	var child = mini_tar.instantiate()
	child.position = position
	child.position += Vector2(randi_range(-40, 40), randi_range(-40, 40))
	child.Player = Player
	get_parent().add_child(child)

func _process(delta: float) -> void:
	if finish_appear_anim and state == "move":
		sine_timer += delta
		y_offset = -abs(sin(sine_timer * 6) * 70)
		$AnimatedSprite2D.position.y = y_offset - 38.0
		if sine_timer >= 0.5:
			sine_timer = 0
			state = "idle"
			$JumpTimer.start()
	if Player.global_position.x > global_position.x:
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false

func look_at_player():
	direction = atan2((global_position.y - Player.position.y), (global_position.x - Player.position.x))
	direction = 180 + round((direction * 180/PI))

func _on_jump_timer_timeout() -> void:
	state = "move"
