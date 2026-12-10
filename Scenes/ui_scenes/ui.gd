extends CanvasLayer

func _process(delta: float) -> void:
	$HEALTHBAR.value = GAME.HEALTH
	$HEALTHBAR/Label.text = "HEALTH " + str(GAME.HEALTH) + "/" + str(GAME.MAX_HEALTH)
	$MANABAR.value = GAME.MANA
	$MANABAR/Label.text = "MANA " + str(floori(GAME.MANA)) + "/" + str(GAME.MAX_MANA)
	
	if GAME.player_state == "eclipse":
		$MANABAR/Label/AnimationPlayer.play("eclipse")
	else:
		if GAME.MANA == GAME.MAX_MANA:
			$MANABAR/Label/AnimationPlayer.play("flicker")
		else:
			$MANABAR/Label/AnimationPlayer.play("RESET")
