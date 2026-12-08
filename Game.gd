extends Node

var HEALTH = 10
var MAX_HEALTH = 10
var MANA = 0
var MAX_MANA = 11

func reset():
	HEALTH = MAX_HEALTH
	MANA = 0

func gain_mana(amount : int):
	MANA += amount
	if amount >= MAX_MANA:
		MANA = MAX_MANA
