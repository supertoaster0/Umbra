extends Enemy

const SPEED = 160
var sine_timer := 0.0
var finish_appear_anim = false
var direction = 0
var state = "move"

func _ready() -> void:
	health = 3
	knockback_magnitude = 500

func _process(delta: float) -> void:
	if finish_appear_anim:
		sine_timer += delta
		$AnimatedSprite2D.position.y = sin(sine_timer * 6) * 8 -25.0

func lose_health(damage):
	super(damage)
	state = "hurt"
	$AnimatedSprite2D/AnimationPlayer.play("flicker")
	$HurtTimer.start()

func _physics_process(delta: float) -> void:
	if Player.global_position.x > global_position.x:
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false
	if state == "move":
		look_at_player()
		var delta_x = cos(deg_to_rad(direction))
		var delta_y = sin(deg_to_rad(direction))
		
		linear_velocity = Vector2(delta_x * SPEED, delta_y * SPEED)

func look_at_player():
	direction = atan2((global_position.y - Player.position.y), (global_position.x - Player.position.x))
	direction = 180 + round((direction * 180/PI))

func _on_hurt_timer_timeout() -> void:
	state = "move"


func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player:
		look_towards(body.global_position)
		body.knockback(angle, 1500)
		body.lose_health(1)
