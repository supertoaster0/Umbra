extends CharacterBody2D
class_name Player

var SPEED_MULTIPLER := 1.0
var sword = preload("res://Scenes/hero_scenes/sword.tscn")
var direction = Vector2(0, 1)
var combo_meter = 0
var can_slash = true
var can_combo = false
var can_move = false
var target_lightr = 1

@onready var anim_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	$AnimatedSprite2D/AnimationPlayer.play("RESET")
	$CollisionShape2D.disabled = true
	var tween = get_tree().create_tween()
	$AnimatedSprite2D.position.y = -position.y - 120
	tween.tween_property($AnimatedSprite2D, "position", Vector2(0, -22.0), 0.6).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	var shadowtween = get_tree().create_tween()
	$Shadow.scale = Vector2(0.1, 0.1)
	shadowtween.tween_property($Shadow, "scale", Vector2(3, 3), 0.6).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
	
	
func _physics_process(delta: float) -> void:
	if can_move:
		var input = Input.get_vector("left", "right", "up", "down").normalized()
		velocity += input * GAME.SPEED * SPEED_MULTIPLER
		if Input.is_action_just_pressed("left"):
			anim_sprite.play("side_walk")
			anim_sprite.flip_h = true
			direction.x = -1
			if abs(input.y) == 0:
				direction.y = 0
		if Input.is_action_just_pressed("right"):
			anim_sprite.play("side_walk")
			anim_sprite.flip_h = false
			direction.x = 1
			if abs(input.y) == 0:
				direction.y = 0
		if Input.is_action_just_pressed("up"):
			anim_sprite.play("front_walk")
			direction.y = -1
			if abs(input.x) == 0:
				direction.x = 0
		if Input.is_action_just_pressed("down"):
			anim_sprite.play("back_walk")
			direction.y = 1
			if abs(input.x) == 0:
				direction.x = 0
				
		if not input:
			if direction.y == -1:
				anim_sprite.play("front_idle")
			elif direction.y == 1:
				anim_sprite.play("back_idle")
			elif direction.x == -1 or direction.x == 1:
				anim_sprite.play("side_idle")

		velocity *= GAME.FRICTION
		if Input.is_action_just_pressed("attack") and can_slash:
			slash(direction)
		if Input.is_action_just_pressed("eclipse"):
			if GAME.player_state == "eclipse":
				stop_eclipse()
			elif GAME.MANA == 11:
				start_eclipse()
		move_and_slide()
	if GAME.player_state == "eclipse":
		SPEED_MULTIPLER = 1.5
		GAME.MANA -= delta * 1.8
		if GAME.MANA <= 0.2:
			stop_eclipse()
	$AnimatedSprite2D/PointLight2D.texture_scale += (target_lightr-$AnimatedSprite2D/PointLight2D.texture_scale) / 5 * delta * 60
	target_lightr = 1 + GAME.MANA * 0.1

func slash(direction):
	if combo_meter < 3:
		combo_meter += 1
	else:
		combo_meter = 1
	if combo_meter == 3:
		velocity += direction.normalized() * GAME.STRIKE_VELOCITY
	else:
		velocity += direction.normalized() * GAME.SLASH_VELOCITY
	$ComboTimer.start()
	$AttackTimer.start()
	can_slash = false
	can_combo = true
	var attack = sword.instantiate()
	attack.direction = direction
	attack.combo = combo_meter
	add_child(attack)


func _on_attack_timer_timeout() -> void:
	can_slash = true


func _on_combo_timer_timeout() -> void:
	can_combo = false
	combo_meter = 0


func _on_fall_timer_timeout() -> void:
	$CollisionShape2D.disabled = false
	can_move = true

func lose_health(damage):
	if GAME.player_state != "eclipse":
		SfxManager.play_sound("hurt")
		$AnimatedSprite2D/AnimationPlayer.play("flash")
		GAME.HEALTH -= damage
		if GAME.HEALTH <= 0:
			get_tree().change_scene_to_file("res://Scenes/ui_scenes/deathscreen.tscn")

func start_eclipse():
	SfxManager.play_sound("eclipse")
	$EclipseParticles.emitting = true
	$AnimatedSprite2D/AnimationPlayer.play("eclipse_start")
	GAME.player_state = "eclipse"

func stop_eclipse():
	$EclipseParticles.emitting = false
	SPEED_MULTIPLER = 1
	GAME.player_state = "idle"
	$AnimatedSprite2D/AnimationPlayer.play("RESET")
	GAME.MANA = floori(GAME.MANA)

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "eclipse_start":
		$AnimatedSprite2D/AnimationPlayer.play("eclipse")

func knockback(angle, magnitude):
	if GAME.player_state != "eclipse":
		velocity = Vector2(cos(deg_to_rad(angle)) * magnitude, sin(deg_to_rad(angle)) * magnitude)
