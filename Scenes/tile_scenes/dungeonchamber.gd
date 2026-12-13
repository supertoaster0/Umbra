extends Node2D
class_name DungeonChamber

@export var Player : CharacterBody2D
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
var enemy_objective = 0
var enemy_list = []
var bounds = [2, 8]

func _ready() -> void:
	get_neighbors()
	enemy_list = get_parent().enemy_list
	enemy_list.shuffle()
	enemy_list.slice(0, randi_range(1, get_parent().enemy_list.size() - GAME.current_level))
	total_of_enemies = enemy_list.size()
	get_total_enemies_that_need_to_die()
	refresh_doors()

func get_neighbors():
	if placement.x < 6:
		if get_parent().GRID[placement.y][placement.x + 1] == "#" or get_parent().GRID[placement.y][placement.x + 1] == "&" or get_parent().GRID[placement.y][placement.x + 1] == "@":
			possible_doors["east"] = true

	if placement.x > 0:
		if get_parent().GRID[placement.y][placement.x - 1] == "#" or get_parent().GRID[placement.y][placement.x - 1] == "&" or get_parent().GRID[placement.y][placement.x - 1] == "@":
			possible_doors["west"] = true

	if placement.y < 6:
		if get_parent().GRID[placement.y + 1][placement.x] == "#" or get_parent().GRID[placement.y + 1][placement.x] == "&" or get_parent().GRID[placement.y + 1][placement.x] == "@":
			possible_doors["south"] = true

	if placement.y > 0:
		if get_parent().GRID[placement.y - 1][placement.x] == "#" or get_parent().GRID[placement.y - 1][placement.x] == "&" or get_parent().GRID[placement.y - 1][placement.x] == "@":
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
		
func enemy_died(amount):
	killed_enemies += 1
	if killed_enemies >= enemy_objective:
		is_locked = false
		SfxManager.play_sound("lock")
		get_parent().current_room_index += 1
		refresh_doors()

func get_total_enemies_that_need_to_die():
	enemy_objective = 0
	for i in enemy_list:
		if i == "tar":
			enemy_objective += 3
		elif i == "goop":
			enemy_objective += 4
		else:
			enemy_objective += 1
