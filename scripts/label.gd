extends Label

@onready var cookie_label: Label = $CookieLabel

func _on_game_update_cole_text(amount) -> void:
	cookie_label.text = str(amount) + " Coles"
