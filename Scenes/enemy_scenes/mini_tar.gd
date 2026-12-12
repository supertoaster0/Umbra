extends Enemy

const SPEED = 200
var state = "move"
var direction = 0
var sine_timer = 0
var y_offset = 0

func _ready() -> void:
	health = 2
	knockback_magnitude = 500

func lose_health(damage):
	super(damage)
	state = "hurt"
	$AnimatedSprite2D/AnimationPlayer.play("flicker")
	$HurtTimer.start()

func _physics_process(delta: float) -> void:
	if state == "move":
		var delta_x = cos(deg_to_rad(direction))
		var delta_y = sin(deg_to_rad(direction))
			
		linear_velocity = Vector2(delta_x * SPEED, delta_y * SPEED)
	elif state == "idle":
		look_at_player()

func _on_hurt_timer_timeout() -> void:
	state = "move"

func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player:
		look_towards(body.global_position)
		body.knockback(angle, 1500)
		body.lose_health(1)

func _process(delta: float) -> void:
	if state == "move":
		sine_timer += delta
		y_offset = -abs(sin(sine_timer * 6) * 50)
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
