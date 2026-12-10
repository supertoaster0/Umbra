extends Area2D

var deals_damage = true

func _ready() -> void:
	$spores.position = position

func _on_life_timer_timeout() -> void:
	queue_free()


func _on_potency_timer_timeout() -> void:
	deals_damage = false


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		var angle = look_towards(body.global_position)
		body.knockback(angle, 1500)
		body.lose_health(1)
		print("tung")


func look_towards(pos) -> float:
	var angle = atan2((global_position.y - pos.y), (global_position.x - pos.x))
	angle = 180 + round((angle * 180/PI))
	return angle
