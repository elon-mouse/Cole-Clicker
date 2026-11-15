extends TextureButton

var gavins = 0
var price = 20


@onready var gavin_label: Label = $"../GavinLabel/GavinLabel"
@onready var game = get_parent()

func _ready() -> void:
	_update_gavin_text()

func _on_click_button_button_up() -> void:
	if game.coles >= price:
		gavins += 1
		game.coles -= price
		Cole.coles = game.coles
		price = round(price * 1.15)
		_update_gavin_text()
		game.emit_signal("UpdateColeText", game.coles)
		Save.savedata()

func _update_gavin_text() -> void:
	gavin_label.text = str(gavins) + " Gavins - Cost " + str(price) + " Coles"
