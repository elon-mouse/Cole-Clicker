extends Control

var gavins: int = 0
var price: int = 20

signal UpdateGavinText

func _on_button_down() -> void:
	if Cole.coles >= Gavin.price:
		Cole.coles -= Gavin.price
		Gavin.gavins += 1
		Gavin.price = round(Gavin.price * 1.15)
		Cole.clickmatplyer += 1
		UpdateGavinText.emit(Gavin.gavins, Gavin.price)
		get_parent().UpdateColeText.emit(Cole.coles)
		Save.savedata()
