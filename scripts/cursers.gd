extends Label

func _on_gavins_update_gavins_text(amount, price) -> void:
	text = str(amount) + " Gavins - Cost " + str(price) + " Coles"
