extends Control

var armans: int = 0
var price: int = 10000

signal UpdateArmanText

func _on_button_down() -> void:
	if Cole.coles >= Arman.price:
		Cole.coles -= Arman.price
		Arman.armans += 1
		Arman.price = round(Arman.price * 2.15)

		UpdateArmanText.emit(Arman.armans, Arman.price)
		get_parent().UpdateColeText.emit(Cole.coles)
		Save.savedata()
