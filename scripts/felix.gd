extends Control

var felixes: int = 0
var price: int = 20

signal UpdateFelixText

func _on_button_down() -> void:
	if Cole.coles >= Felix.price:
		Cole.coles -= Felix.price
		Felix.felixes += 1
		Felix.price = round(Felix.price * 1.15)
		Cole.clickmatplyer += 10
		UpdateFelixText.emit(Felix.felixes, Felix.price)
		get_parent().UpdateColeText.emit(Cole.coles)
		Save.savedata()
