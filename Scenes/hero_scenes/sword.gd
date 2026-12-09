extends Area2D

var combo = 1
var direction = Vector2.ZERO
var angle = 0

func _ready() -> void:
	match combo:
		1:
			$AnimatedSprite2D.play("slash1")
			rotation_degrees = rad_to_deg(direction.angle()) - 45
			SfxManager.play_sound("slash")
		2:
			$AnimatedSprite2D.play("slash2")
			rotation_degrees = rad_to_deg(direction.angle()) - 135
			SfxManager.play_sound("slash")
		3:
			$AnimatedSprite2D.play("strike")
			rotation_degrees = rad_to_deg(direction.angle()) - 90
			SfxManager.play_sound("strike")
			
	#$AnimatedSprite2D.rotation_degrees = 45
	var dir = posmod((round(rotation_degrees)), 360)
	if dir <= 225 and dir >= 125:
		z_index = -1
	else:
		z_index = 1

func _on_life_timer_timeout() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Enemy:
		look_towards(to_global(body.position))
		body.linear_velocity = Vector2(cos(deg_to_rad(angle)) * body.knockback_magnitude, sin(deg_to_rad(angle)) * body.knockback_magnitude)
		body.lose_health(1)
		get_tree().paused = true
		await get_tree().create_timer(.1).timeout
		get_tree().paused = false

func look_towards(pos):
	angle = atan2((to_global(position).y - pos.y), (to_global(position).x - pos.x))
	angle = 180 + round((angle * 180/PI))
