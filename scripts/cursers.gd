extends Label

@onready var cursers: Label = $"."


func _on_gavin_update_gavin_text(amount, price) -> void:
	cursers.text = str(amount) + " Gavins " + str(price)
