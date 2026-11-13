extends Label

func _on_gavin_update_gavin_text(amount, price) -> void:
	text = str(amount) + " Gavins - Cost " + str(price) + " Coles"
