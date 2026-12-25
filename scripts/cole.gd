extends Control

var coles: int = 0
var clickmatplyer: int = 1

func _ready() -> void:
	Save.loaddata()
	UpdateColeText.emit(Cole.coles)
	if has_node("Gavin"):
		get_node("Gavin").UpdateGavinText.emit(Gavin.gavins, Gavin.price)

	if has_node("Felix"):
		get_node("Felix").UpdateFelixText.emit(Felix.felixes, Felix.price)

	if has_node("Ryan"):
		get_node("Ryan").UpdateRyanText.emit(Ryan.ryans, Ryan.price)

signal UpdateColeText

func _on_click_button_button_up() -> void:
	Cole.coles += Cole.clickmatplyer
	UpdateColeText.emit(Cole.coles)
	Save.savedata()
