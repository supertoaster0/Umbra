extends Area2D

var combo = 1
var direction = Vector2.ZERO

func _ready() -> void:
	match combo:
		1:
			$AnimatedSprite2D.play("slash1")
			rotation_degrees = rad_to_deg(direction.angle()) - 45
		2:
			$AnimatedSprite2D.play("slash2")
			rotation_degrees = rad_to_deg(direction.angle()) - 135
		3:
			$AnimatedSprite2D.play("strike")
			rotation_degrees = rad_to_deg(direction.angle()) - 90
	#$AnimatedSprite2D.rotation_degrees = 45
	var dir = posmod((round(rotation_degrees)), 360)
	if dir <= 225 and dir >= 125:
		z_index = -1
	else:
		z_index = 1
	print(dir)

func _on_life_timer_timeout() -> void:
	queue_free()
