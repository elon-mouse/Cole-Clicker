extends Control

var felixes: int = 0
var price: int = 100

signal UpdateFelixText

func _on_button_down() -> void:
	if Cole.coles >= Felix.price:
		Cole.coles -= Felix.price
		Felix.felixes += 1
		Felix.price = round(Felix.price * 2.15)
		Cole.clickmatplyer += 10
		UpdateFelixText.emit(Felix.felixes, Felix.price)
		get_parent().UpdateColeText.emit(Cole.coles)
		Save.savedata()
