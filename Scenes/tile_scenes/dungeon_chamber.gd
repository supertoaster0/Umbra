extends Node2D

@export var Player : CharacterBody2D
var wisp = preload("res://Scenes/enemy_scenes/wisp.tscn")
var placement := Vector2.ZERO
var is_locked = false
var enemies_beaten = false
var spawned_enemies = false
var possible_doors = {
	"north" : false,
	"south" : false,
	"east" : false,
	"west" : false,
}
var total_of_enemies = randi_range(1, 2)
var amount_of_enemies = 0
var killed_enemies = 0

func _ready() -> void:
	get_neighbors()
	refresh_doors()

func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player and not spawned_enemies:
		is_locked = true
		refresh_doors()
		$SpawnTimer.start()
		spawned_enemies = true

func get_neighbors():
	if placement.x < 6:
		if get_parent().GRID[placement.y][placement.x + 1] == "#" or get_parent().GRID[placement.y][placement.x + 1] == "x":
			possible_doors["east"] = true

	if placement.x > 0:
		if get_parent().GRID[placement.y][placement.x - 1] == "#":
			possible_doors["west"] = true

	if placement.y < 6:
		if get_parent().GRID[placement.y + 1][placement.x] == "#":
			possible_doors["south"] = true

	if placement.y > 0:
		if get_parent().GRID[placement.y - 1][placement.x] == "#":
			possible_doors["north"] = true

func refresh_doors():
	if not is_locked:
		$"OPEN DUNGEON".collision_enabled = false
		if possible_doors["east"]:
			$EastDoor.show()
		if possible_doors["west"]:
			$WestDoor.show()
		if possible_doors["north"]:
			$NorthDoor.show()
		if possible_doors["south"]:
			$SouthDoor.show()
	else:
		$"OPEN DUNGEON".collision_enabled = true
		$NorthDoor.hide()
		$SouthDoor.hide()
		$EastDoor.hide()
		$WestDoor.hide()

func spawn_wisp():
	var enemy = wisp.instantiate()
	enemy.position.x = randi_range(200, 830)
	enemy.position.y = randi_range(200, 700)
	enemy.Player = Player
	add_child(enemy)

func _on_spawn_timer_timeout() -> void:
	amount_of_enemies += 1
	spawn_wisp()
	if amount_of_enemies < total_of_enemies:
		$SpawnTimer.start()

func enemy_died(amount):
	killed_enemies += 1
	if killed_enemies >= total_of_enemies:
		is_locked = false
		refresh_doors()
