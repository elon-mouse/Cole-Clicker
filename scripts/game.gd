extends Control

var save_path = "user://userdata.save"

var coles = 0
var clickmatplyer = 1

func _ready() -> void:
	loaddata()
	emit_signal("UpdateColeText", coles, "UpdateGavinText", Gavin.gavins)

# Holy youtube tutral code for files
func savedata():
	var data = {
		"coles": coles,
	}
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(data)
	file.close()
func loaddata():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		var data = file.get_var()
		file.close()
		if typeof(data) == TYPE_DICTIONARY:
			coles = data.get("coles", 0)
	else:
		savedata()


signal UpdateColeText

func _on_click_button_button_up() -> void:
	coles = coles + 1 * clickmatplyer
	emit_signal("UpdateColeText", coles)
	savedata()
