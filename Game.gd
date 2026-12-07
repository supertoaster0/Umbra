extends Node

var HEALTH = 10
var MAX_HEALTH = 10
var MANA = 0
var MAX_MANA = 11

func reset():
	HEALTH = MAX_HEALTH
	MANA = 0

func lose_health(damage):
	if HEALTH <= 0:
		pass
