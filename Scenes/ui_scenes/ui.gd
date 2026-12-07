extends CanvasLayer

func _process(delta: float) -> void:
	$HEALTHBAR.value = GAME.HEALTH
	$HEALTHBAR/Label.text = "HEALTH " + str(GAME.HEALTH) + "/" + str(GAME.MAX_HEALTH)
	$MANABAR.value = GAME.MANA
	$MANABAR/Label.text = "MANA " + str(GAME.MANA) + "/" + str(GAME.MAX_MANA)
