extends Label

signal potato

func trigger_signal():
	potato.emit()
