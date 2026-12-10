extends Node

var HEALTH = 10
var MAX_HEALTH = 10
var MANA = 0
var MAX_MANA = 11
var player_state = "idle"
var ATK_POWER = 1
var SPEED = 200
var SLASH_VELOCITY = 300
var STRIKE_VELOCITY = 1800
var FRICTION = 0.7

func reset():
	HEALTH = MAX_HEALTH
	MANA = 0

func gain_mana(amount : int):
	MANA += amount
	if MANA >= MAX_MANA:
		MANA = MAX_MANA
