extends Enemy

const SPEED = 60
var sine_timer := 0.0
var finish_appear_anim = false
var direction = 0
var state = "idle"

func _ready() -> void:
	health = 4
	knockback_magnitude = 300
	$AnimatedSprite2D.position = Vector2(0, -39.0)
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	$AnimatedSprite2D.position.y = -position.y - 120
	tween.tween_property($AnimatedSprite2D, "position", Vector2(0, -41.0), 0.6).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var shadowtween = get_tree().create_tween()
	$Shadow.scale = Vector2(0.1, 0.1)
	shadowtween.tween_property($Shadow, "scale", Vector2(5, 5), 0.6).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
	$PlayerCollider/CollisionShape2D.set_deferred("disabled", true)
	

func lose_health(damage):
	if state != "attack":
		super(damage)
		state = "idle"
		$AnimatedSprite2D/AnimationPlayer.play("flash")
		$AnimatedSprite2D.play("Idle")
		$HurtTimer.start()
		$IdleTimer.paused = true


func _on_init_timer_timeout() -> void:
	finish_appear_anim = true
	$CollisionShape2D.disabled = false
	$AnimatedSprite2D.play("Walk")
	$IdleTimer.start()
	state = "move"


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
	if state == "attack":
		if $AnimatedSprite2D.frame == 6:
			$PlayerCollider/CollisionShape2D.set_deferred("disabled", false)
			$AttackTimer.start()

func look_at_player():
	direction = atan2((global_position.y - Player.position.y), (global_position.x - Player.position.x))
	direction = 180 + round((direction * 180/PI))

func _on_hurt_timer_timeout() -> void:
	state = "attack"
	$AnimatedSprite2D.play("Stomp")
	$AnimatedSprite2D.position = Vector2(-10.0, -58.0)
	$IdleTimer.stop()
	$StompTimer.start()

func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player:
		look_towards(body.global_position)
		body.knockback(angle, 2500)
		body.lose_health(3)


func _on_idle_timer_timeout() -> void:
	state = "attack"
	$AnimatedSprite2D.play("Stomp")
	$AnimatedSprite2D.position = Vector2(-10.0, -58.0)
	$StompTimer.start()

func _on_attack_timer_timeout() -> void:
	$AnimatedSprite2D.position = Vector2(0, -39.0)
	$PlayerCollider/CollisionShape2D.set_deferred("disabled", true)
	$AnimatedSprite2D.play("Walk")
	state = "move"
	$IdleTimer.start()


func _on_stomp_timer_timeout() -> void:
	SfxManager.play_sound("stomp")

func _on_animated_sprite_2d_frame_changed() -> void:
	if $AnimatedSprite2D.animation == "Stomp":
		if $AnimatedSprite2D.frame == 6:
			$landparticles.play("particles")
			$landparticles/AnimationPlayer.play("fade")
