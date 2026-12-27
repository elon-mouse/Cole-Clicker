extends Label


func _on_arman_update_arman_text(amount, price) -> void:
	text = str(amount) + " Armans - Price " + str(price)
