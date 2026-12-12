extends DungeonChamber

var mushroom = preload("res://Scenes/enemy_scenes/mushroom.tscn")
var wisp = preload("res://Scenes/enemy_scenes/wisp.tscn")
var golem = preload("res://Scenes/enemy_scenes/stone_golem.tscn")

func _ready() -> void:
	super()
	bounds = [6, 10]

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

func _on_player_collider_body_entered(body: Node2D) -> void:
	if body is Player and not spawned_enemies:
		SfxManager.play_sound("lock")
		is_locked = true
		refresh_doors()
		$SpawnTimer.start()
		spawned_enemies = true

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
