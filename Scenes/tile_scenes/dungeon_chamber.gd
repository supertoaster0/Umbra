extends Node2D

@export var Player : CharacterBody2D
var wisp = preload("res://Scenes/enemy_scenes/wisp.tscn")
var placement := Vector2.ZERO
var is_locked = false
var enemies_beaten = false
var spawned_enemies = false
var opened_doors = {
	"north" : false,
	"south" : false,
	"east" : false,
	"west" : false,
}
var total_of_enemies = randi_range(4, 7)
var amount_of_enemies = 0

func _ready() -> void:
	refresh_doors()

func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player and not spawned_enemies:
		is_locked = true
		refresh_doors()
		$SpawnTimer.start()
		spawned_enemies = true


func refresh_doors():
	if not is_locked:
		$"OPEN DUNGEON".collision_enabled = false
		if opened_doors["east"]:
			$EastDoor.show()
		if opened_doors["west"]:
			$SouthDoor.show()
		if opened_doors["north"]:
			$NorthDoor.show()
		if opened_doors["south"]:
			$SouthDoor.show()
	else:
		$"OPEN DUNGEON".collision_enabled = true
		$NorthDoor.hide()
		$SouthDoor.hide()
		$EastDoor.hide()
		$WestDoor.hide()

func spawm_wisp():
	var enemy = wisp.instantiate()
	enemy.position.x = position.x + randi_range(200, 830)
	enemy.position.y = position.y + randi_range(200, 700)
	enemy.Player = Player
	add_child(enemy)

func _on_spawn_timer_timeout() -> void:
	amount_of_enemies += 1
	spawm_wisp()
	if amount_of_enemies < total_of_enemies:
		$SpawnTimer.start()
