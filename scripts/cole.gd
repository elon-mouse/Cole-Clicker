extends Control

var coles = 0
var clickmatplyer = 1

func _ready() -> void:
	Save.loaddata()
	coles = Cole.coles
	emit_signal("UpdateColeText", coles)

signal UpdateColeText

func _on_click_button_button_up() -> void:
	coles = coles + 1 * clickmatplyer
	Cole.coles = coles
	emit_signal("UpdateColeText", coles)
	Save.savedata()
