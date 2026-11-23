extends Label

@onready var felix_label: Label = $"."

func _on_felix_button_down(amount, price) -> void:
	text = str(amount) + " felixes - Price " + str(price)
