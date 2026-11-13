extends Control

var coles = 0
var clickmatplyer = 1

signal UpdateColeText

func _on_click_button_button_up() -> void:
	coles = coles + 1 * clickmatplyer
	emit_signal("UpdateColeText", coles)
	print(coles)
