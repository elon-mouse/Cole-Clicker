extends TextureButton

var gavins = 0
var price = 20

func _on_click_button_button_up() -> void:
	if Global.coles >= price:
		gavins += 1
		Global.coles -= price
		price = round(price * 1.15)
		Global.coles = Global.coles - price
