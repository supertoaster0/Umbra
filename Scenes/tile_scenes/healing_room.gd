extends DungeonChamber

func _ready() -> void:
	get_neighbors()
	refresh_doors()
