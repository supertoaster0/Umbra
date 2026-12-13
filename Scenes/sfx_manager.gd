extends Node

func play_sound(sound : String):
	match sound.to_upper():
		"SLASH":
			$Slash.pitch_scale = randf_range(0.7, 1.0)
			$Slash.play()
		"STRIKE":
			$Strike.play()
		"HIT":
			$Hit.play()
		"KILL":
			$Kill.play()
		"HURT":
			$Hurt.play()
		"LOCK":
			$Lock.play()
		"SPORES":
			$SporeExplosion.play()
		"ECLIPSE":
			$Eclipse.play()
		"STOMP":
			$GolemStomp.play()
		"HEAL":
			$Heal.play()
		"DIE":
			$Die.play()
		"CLICK":
			$Click.play()
		"SPIKES":
			$Spikes.play()
