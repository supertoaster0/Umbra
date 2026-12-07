extends RigidBody2D
class_name Enemy

var health = 5
var knockback_magnitude := 0.0
var angle = 0
var Player : CharacterBody2D

func lose_health(damage):
	health -= 1
	if health <= 0 :
		health = 0
		GAME.MANA += 1
		queue_free()


func look_towards(pos):
	angle = atan2((to_global(position).y - pos.y), (to_global(position).x - pos.x))
	angle = 180 + round((angle * 180/PI))
