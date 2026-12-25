extends Label

@onready var felix_label: Label = $"."

func _on_felix_update_felix_text(amount, price) -> void:
	text = str(amount) + " felixes - Price " + str(price)
