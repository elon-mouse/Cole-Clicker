extends Control

var random = RandomNumberGenerator.new()
var coles: int = 0
var clickmatplyer: int = 1

func _ready() -> void:
	Save.loaddata()
	UpdateColeText.emit(Cole.coles)
	update_income_label()
	if has_node("Gavin"):
		get_node("Gavin").UpdateGavinText.emit(Gavin.gavins, Gavin.price)

	if has_node("Felix"):
		get_node("Felix").UpdateFelixText.emit(Felix.felixes, Felix.price)

	if has_node("Ryan"):
		get_node("Ryan").UpdateRyanText.emit(Ryan.ryans, Ryan.price)

	if has_node("Arman"):
		get_node("Arman").UpdateArmanText.emit(Arman.armans, Arman.price)

signal UpdateColeText

func _on_click_button_button_up() -> void:
	Cole.coles += Cole.clickmatplyer
	UpdateColeText.emit(Cole.coles)
	Save.savedata()



func income_per_second() -> int:
	return Ryan.ryans * 32 + Arman.armans * 128

func update_income_label() -> void:
	if has_node("PerSecoundLabel/PerSecoundLabel"):
		$PerSecoundLabel/PerSecoundLabel.text = str(income_per_second()) + " Coles Per Second"

func _on_timer_timeout() -> void:
	Cole.coles += income_per_second()
	UpdateColeText.emit(Cole.coles)
	update_income_label()
	Save.savedata()
