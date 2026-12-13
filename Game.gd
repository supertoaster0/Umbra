extends Node

var HEALTH = 10
const MAX_HEALTH = 10
var MANA = 0
const MAX_MANA = 11
var player_state = "idle"
var ATK_POWER = 1
var SPEED = 200
var SLASH_VELOCITY = 300
var STRIKE_VELOCITY = 1800
var FRICTION = 0.7

var current_level = 1

func reset():
	HEALTH = MAX_HEALTH
	MANA = 0

func gain_mana(amount : int):
	MANA += amount
	if MANA >= MAX_MANA:
		MANA = MAX_MANA

func next_level():
	match current_level:
		1:
			get_tree().change_scene_to_file("res://Rooms/level1.tscn")
		2:
			get_tree().change_scene_to_file("res://Rooms/level2.tscn")
		3:
			get_tree().change_scene_to_file("res://Rooms/level3.tscn")
		4:
			get_tree().change_scene_to_file("res://Scenes/ui_scenes/victory.tscn")
