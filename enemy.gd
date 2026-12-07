extends RigidBody2D
class_name Enemy

var health = 5
var Player : CharacterBody2D

func lose_health(damage):
	health -= 1
	if health <= 0 :
		health = 0
		GAME.MANA += 1
		queue_free()
