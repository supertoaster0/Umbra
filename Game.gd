extends Node

var HEALTH = 10
var MAX_HEALTH = 10
var MANA = 0
var MAX_MANA = 11
var player_state = "idle"

func reset():
	HEALTH = MAX_HEALTH
	MANA = 0

func gain_mana(amount : int):
	MANA += amount
	if MANA >= MAX_MANA:
		MANA = MAX_MANA
