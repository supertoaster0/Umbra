extends DungeonChamber

var sine_timer := 0.0
var gravity = 2100
var start_fall = false

func _ready() -> void:
	get_neighbors()
	refresh_doors()

func _on_heart_body_entered(body: Node2D) -> void:
	if body is Player:
		$Heart.queue_free()
		GAME.HEALTH = GAME.MAX_HEALTH
