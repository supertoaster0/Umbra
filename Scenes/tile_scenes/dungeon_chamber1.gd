extends Node2D

@export var Player : CharacterBody2D
var mushroom = preload("res://Scenes/enemy_scenes/mushroom_2.tscn")
var wisp = preload("res://Scenes/enemy_scenes/wisp.tscn")
var golem = preload("res://Scenes/enemy_scenes/stone_golem.tscn")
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
var total_of_enemies = 3
var amount_of_enemies = 0
var killed_enemies = 0
var enemy_list = [
	"mushroom", "mushroom", "golem", "wisp"
]
var bounds = []

func _ready() -> void:
	get_neighbors()
	refresh_doors()

func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player and not spawned_enemies:
		SfxManager.play_sound("lock")
		bounds = get_parent().enemy_list[get_parent().current_room_index][0]
		enemy_list = get_parent().enemy_list[get_parent().current_room_index].slice(1)
		enemy_list.shuffle()
		total_of_enemies = enemy_list.size()
		print(enemy_list)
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
		if possible_doors["east"]:
			$EastDoor.show()
			$WallCollisions/EastCollider.set_deferred("disabled", true)
		if possible_doors["west"]:
			$WestDoor.show()
			$WallCollisions/WestCollider.set_deferred("disabled", true)
		if possible_doors["north"]:
			$NorthDoor.show()
			$WallCollisions/NorthCollider.set_deferred("disabled", true)
		if possible_doors["south"]:
			$SouthDoor.show()
			$WallCollisions/SouthCollider.set_deferred("disabled", true)
	else:
		$NorthDoor.hide()
		$SouthDoor.hide()
		$EastDoor.hide()
		$WestDoor.hide()
		$WallCollisions/NorthCollider.set_deferred("disabled", false)
		$WallCollisions/SouthCollider.set_deferred("disabled", false)
		$WallCollisions/WestCollider.set_deferred("disabled", false)
		$WallCollisions/EastCollider.set_deferred("disabled", false)
		

func spawn_wisp():
	var enemy = wisp.instantiate()
	enemy.position.x = randi_range(200, 800)
	enemy.position.y = randi_range(250, 800)
	enemy.Player = Player
	add_child(enemy)

func spawn_golem():
	var enemy = golem.instantiate()
	enemy.position.x = randi_range(200, 800)
	enemy.position.y = randi_range(250, 800)
	enemy.Player = Player
	add_child(enemy)
	
func spawn_mushroom():
	var enemy = mushroom.instantiate()
	enemy.position.x = randi_range(200, 800)
	enemy.position.y = randi_range(250, 800)
	enemy.Player = Player
	add_child(enemy)

func _on_spawn_timer_timeout() -> void:
	amount_of_enemies += 1
	if enemy_list[amount_of_enemies - 1] == "wisp":
		spawn_wisp()
	elif enemy_list[amount_of_enemies - 1] == "golem":
		spawn_golem()
	elif enemy_list[amount_of_enemies - 1] == "mushroom":
		spawn_mushroom()
	if amount_of_enemies < total_of_enemies:
		$SpawnTimer.wait_time = randf_range(bounds[0], bounds[1])
		$SpawnTimer.start()

func enemy_died(amount):
	killed_enemies += 1
	if killed_enemies >= total_of_enemies:
		is_locked = false
		SfxManager.play_sound("lock")
		get_parent().current_room_index += 1
		refresh_doors()
