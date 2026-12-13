extends Enemy

const SPEED = 150
var sine_timer := 0.0
var finish_appear_anim = false
var direction = 0
var state = "idle"

func _ready() -> void:
	health = 4
	knockback_magnitude = 50
	$PlayerCollider.monitoring = false
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	$AnimatedSprite2D.position.y = -position.y - 120
	tween.tween_property($AnimatedSprite2D, "position", Vector2(0, -44.0), 0.6).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var shadowtween = get_tree().create_tween()
	$Shadow.scale = Vector2(0.1, 0.1)
	shadowtween.tween_property($Shadow, "scale", Vector2(3.0, 3.0), 0.6).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)

func lose_health(damage):
	if state == "idle" or state == "move":
		super(damage)
		$AnimatedSprite2D.play("spike_attack")

func _process(delta: float) -> void:
	print($PlayerCollider.monitoring)
	if finish_appear_anim:
		sine_timer += delta
		$AnimatedSprite2D.position.y = sin(sine_timer * 6) * 8 -25.0

func _physics_process(_delta: float) -> void:
	if state == "move":
		look_at_player()
		var delta_x = cos(deg_to_rad(direction))
		var delta_y = sin(deg_to_rad(direction))
			
		linear_velocity = Vector2(delta_x * SPEED, delta_y * SPEED)

func look_at_player():
	direction = atan2((global_position.y - Player.position.y), (global_position.x - Player.position.x))
	direction = 180 + round((direction * 180/PI))

func _on_init_timer_timeout() -> void:
	finish_appear_anim = true
	$CollisionShape2D.disabled = false
	state = "move"

func _on_hurt_timer_timeout() -> void:
	state = "move"

func _on_animated_sprite_2d_frame_changed() -> void:
	if $AnimatedSprite2D.animation == "spike_attack":
		if $AnimatedSprite2D.frame == 1:
			print("spikesss")
			SfxManager.play_sound("SPIKES")
			$PlayerCollider.monitoring = true
			$spikeTimer.start()

func _on_spike_timer_timeout() -> void:
	SfxManager.play_sound("SPIKES")
	$AnimatedSprite2D.play("Idle")
	state = "move"
	$PlayerCollider.monitoring = false


func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player:
		if $AnimatedSprite2D.animation == "spike_attack":
			$AnimatedSprite2D.play("Idle")
			state = "move"
		body.lose_health(1)
