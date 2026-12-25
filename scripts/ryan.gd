extends Control

var per_secound: int = 0
var ryans: int = 0
var price: int = 1000

signal UpdateRyanText

func _on_button_down() -> void:
	if Cole.coles >= Ryan.price:
		Cole.coles -= Ryan.price
		Ryan.ryans += 1
		Ryan.price = round(Ryan.price * 1.15)

		UpdateRyanText.emit(Ryan.ryans, Ryan.price)
		get_parent().UpdateColeText.emit(Cole.coles)
		Save.savedata()
