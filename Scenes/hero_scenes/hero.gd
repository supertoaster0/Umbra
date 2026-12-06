extends CharacterBody2D

const SPEED = 200
const SLASH_VELOCITY = 300
const STRIKE_VELOCITY = 1800
const FRICTION = 0.76
var sword = preload("res://Scenes/hero_scenes/sword.tscn")
var direction = Vector2(0, 1)
var combo_meter = 0
var can_slash = true
var can_combo = false

func _physics_process(delta: float) -> void:
	var input = Input.get_vector("left", "right", "up", "down").normalized()
	velocity += input * SPEED
	if Input.is_action_just_pressed("left"):
		direction.x = -1
		if abs(input.y) == 0:
			direction.y = 0
	if Input.is_action_just_pressed("right"):
		direction.x = 1
		if abs(input.y) == 0:
			direction.y = 0
	if Input.is_action_just_pressed("up"):
		direction.y = -1
		if abs(input.x) == 0:
			direction.x = 0
	if Input.is_action_just_pressed("down"):
		direction.y = 1
		if abs(input.x) == 0:
			direction.x = 0

	velocity *= FRICTION
	if Input.is_action_just_pressed("attack") and can_slash:
		slash(direction)
	move_and_slide()

func slash(direction):
	if combo_meter < 3:
		combo_meter += 1
	else:
		combo_meter = 1
	if combo_meter == 3:
		velocity += direction.normalized() * STRIKE_VELOCITY
	else:
		velocity += direction.normalized() * SLASH_VELOCITY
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
