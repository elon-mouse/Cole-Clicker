extends TextureButton

var felixes = 0
var price = 100


@onready var felix_label: Label = $"../FelixLabel/FelixLabel"
@onready var game = get_parent()

func _ready() -> void:
	_update_felix_text()

func _on_click_button_button_up() -> void:
	if game.coles >= price:
		felixes += 1
		game.coles -= price
		Cole.coles = game.coles
		price = round(price * 1.15)
		_update_felix_text()
		game.emit_signal("UpdateColeText", game.coles)
		Save.savedata()

func _update_felix_text() -> void:
	felix_label.text = str(felixes) + " felix - Cost " + str(price) + " Coles"
