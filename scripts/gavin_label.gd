extends Label

@onready var gavin_label: Label = $"."

func _on_gavin_update_gavin_text(amount, price) -> void:
	text = str(amount) + " Gavins - Price " + str(price)
