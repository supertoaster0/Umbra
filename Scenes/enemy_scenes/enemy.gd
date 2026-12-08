extends RigidBody2D
class_name Enemy

var health = 5
var knockback_magnitude := 0.0
var angle = 0
var Player : CharacterBody2D

func lose_health(damage):
	GAME.gain_mana(1)
	health -= 1
	if health <= 0:
		SfxManager.play_sound("kill")
		health = 0
		queue_free()
		get_parent().enemy_died(1)
	else:
		SfxManager.play_sound("hit")


func look_towards(pos):
	angle = atan2((global_position.y - pos.y), (global_position.x - pos.x))
	angle = 180 + round((angle * 180/PI))
