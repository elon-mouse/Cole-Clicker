extends Label


func _on_ryan_update_ryan_text(amount, price) -> void:
	text = str(amount) + " Ryans - Price " + str(price)
