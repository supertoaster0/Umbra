extends Enemy

const SPEED = 160
var sine_timer := 0.0
var finish_appear_anim = false
var direction = 0
var state = "idle"

var puddle = preload("res://Scenes/enemy_scenes/goop_puddle.tscn")
var mini_goop = preload("res://Scenes/enemy_scenes/mini_goop.tscn")

func _ready() -> void:
	health = 4
	knockback_magnitude = 500
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	$AnimatedSprite2D.position.y = -position.y - 120
	tween.tween_property($AnimatedSprite2D, "position", Vector2(0, -14.0), 0.9).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var shadowtween = get_tree().create_tween()
	$Shadow.scale = Vector2(0.1, 0.1)
	shadowtween.tween_property($Shadow, "scale", Vector2(2, 2), 0.9).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
	$PlayerCollider/CollisionShape2D.disabled = true
	$puddleTimer.start()

func _process(delta: float) -> void:
	if finish_appear_anim:
		sine_timer += delta
		$AnimatedSprite2D.position.y = sin(sine_timer * 6) * 8 -25.0

func lose_health(damage):
	super(damage)
	if health <= 0:
		for i in 3:
			spawn_goop()
	state = "hurt"
	$AnimatedSprite2D/AnimationPlayer.play("flicker")
	$HurtTimer.start()

func _physics_process(_delta: float) -> void:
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


func _on_init_timer_timeout() -> void:
	finish_appear_anim = true
	$CollisionShape2D.disabled = false
	$PlayerCollider/CollisionShape2D.disabled = false
	state = "move"


func _on_hurt_timer_timeout() -> void:
	state = "move"


func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player:
		look_towards(body.global_position)
		body.knockback(angle, 1500)
		body.lose_health(1)
		
func spawn_puddle():
	var new_puddle = puddle.instantiate()
	new_puddle.position = position
	get_parent().add_child(new_puddle)
	
func spawn_goop():
	var child = mini_goop.instantiate()
	child.position = position
	child.position += Vector2(randi_range(-40, 40), randi_range(-40, 40))
	child.Player = Player
	get_parent().add_child(child)

func _on_puddle_timer_timeout() -> void:
	spawn_puddle()
