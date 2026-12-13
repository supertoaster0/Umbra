extends Area2D

const SPEED = 700
var Player : Player
var direction = 0

func _ready() -> void:
	direction = look_towards(Player.global_position)
	print(direction)

func _process(delta: float) -> void:
	$Sprite2D.rotation += delta * 2
	var delta_x = cos(deg_to_rad(direction))
	var delta_y = sin(deg_to_rad(direction))
	
	position.x += delta_x * delta * SPEED
	position.y += delta_y * delta * SPEED


func look_towards(pos):
	var angle = 0
	angle = atan2((global_position.y - pos.y), (global_position.x - pos.x))
	angle = 180 + round((angle * 180/PI))
	return angle


func _on_timer_timeout() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		queue_free()
		body.knockback(look_towards(body.global_position), 1500)
		body.lose_health(1)
