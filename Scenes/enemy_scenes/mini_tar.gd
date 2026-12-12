extends Enemy

const SPEED = 200
var state = "move"
var target = Vector2.ZERO

func _ready() -> void:
	health = 3
	knockback_magnitude = 500
	get_target()
	$WalkTimer.start()

func lose_health(damage):
	super(damage)
	state = "hurt"
	$AnimatedSprite2D/AnimationPlayer.play("flicker")
	$AnimatedSprite2D.play("Idle")
	$HurtTimer.start()

func _physics_process(delta: float) -> void:
	if state == "move":
		var delta_x = cos(deg_to_rad(angle))
		var delta_y = sin(deg_to_rad(angle))
		
		linear_velocity = Vector2(delta_x * SPEED, delta_y * SPEED)
		if position.distance_to(target) <= 100:
			$WalkTimer.stop()
			$IdleTimer.start()
			$AnimatedSprite2D.play("Idle")
			state = "idle"
		
		
	if target.x > position.x:
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false

func _on_hurt_timer_timeout() -> void:
	$AnimatedSprite2D.play("Walk")
	get_target()
	state = "move"


func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player:
		look_towards(body.global_position)
		body.knockback(angle, 1500)
		body.lose_health(1)


func _on_walk_timer_timeout() -> void:
	$IdleTimer.start()
	$AnimatedSprite2D.play("Idle")
	state = "idle"


func _on_idle_timer_timeout() -> void:
	$WalkTimer.start()
	$AnimatedSprite2D.play("Walk")
	get_target()
	state = "move"

func get_target():
	target = Vector2(randi_range(280, 600), randi_range(380, 670))
	var direction = atan2((position.y - target.y), (position.x - target.x))
	direction = 90 + round((direction * 180/PI))
	angle = direction + 90 % 360
