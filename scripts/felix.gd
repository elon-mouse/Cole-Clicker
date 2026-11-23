extends Control

var felixes: int = 0
var price: int = 20

signal UpdateGavinText

func _on_button_down() -> void:
	if Cole.coles >= Felix.price:
		Cole.coles -= Felix.price
		Felix.gavins += 1
		Felix.price = round(Felix.price * 1.15)
		Cole.clickmatplyer += 1
		UpdateGavinText.emit(Felix.gavins, Felix.price)
		get_parent().UpdateColeText.emit(Cole.coles)
		Save.savedata()
