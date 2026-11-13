extends TextureButton

var gavins = 0
var price = 20

signal UpdateGavinText




func _on_click_button_button_up() -> void:
	if Cole.coles >= price:
		gavins += 1
		Cole.coles -= price
		price = round(price * 1.15)
		Cole.coles = Global.coles - price
		emit_signal("UpdateGavinText", gavins)
		Cole.savedata()
