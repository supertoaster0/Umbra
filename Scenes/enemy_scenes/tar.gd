extends Enemy

const SPEED = 80
var finish_appear_anim = false
var state = "idle"
var mini_tar = preload("res://Scenes/enemy_scenes/mini_tar.tscn")
var target = Vector2.ZERO

func _ready() -> void:
	health = 3
	knockback_magnitude = 500
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	$AnimatedSprite2D.position.y = -position.y - 120
	tween.tween_property($AnimatedSprite2D, "position", Vector2(0, -50.0), 0.6).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var shadowtween = get_tree().create_tween()
	$Shadow.scale = Vector2(0.1, 0.1)
	shadowtween.tween_property($Shadow, "scale", Vector2(5, 5), 0.6).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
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
	if finish_appear_anim:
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

func _on_init_timer_timeout() -> void:
	finish_appear_anim = true
	$CollisionShape2D.disabled = false
	$PlayerCollider/CollisionShape2D.disabled = false
	$WalkTimer.start()
	get_target()
	state = "move"


func _on_hurt_timer_timeout() -> void:
	$AnimatedSprite2D.play("Walk")
	get_target()
	state = "move"


func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player:
		look_towards(body.global_position)
		body.knockback(angle, 1500)
		body.lose_health(1)

func spawn_child():
	var child = mini_tar.instantiate()
	child.position = position
	child.Player = Player
	get_parent().add_child(child)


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
