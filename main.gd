extends Node

@onready var Player: CharacterBody2D = $Hero
@onready var Camera: Camera2D = $Camera2D
var current_room = Vector2.ZERO


func _process(delta: float) -> void:
	if Player.position.x < current_room.x * 1280:
		current_room.x -= 1
	if Player.position.x > current_room.x * 1280 + 1280:
		current_room.x += 1
	if Player.position.y < current_room.y * 720:
		current_room.y -= 1
	if Player.position.y > current_room.y * 720 + 720:
		current_room.y += 1
	Camera.position.x = current_room.x * 1280 + 640
	Camera.position.y = current_room.y * 720 + 360
