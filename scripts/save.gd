extends Node

var gavins = 0
var save_path = "user://userdata.save"

# Holy youtube tutral code for files
func savedata():
	var data = {
		"coles": Cole.coles,
		"gavins": Gavin.gavins,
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
			Cole.coles = data.get("coles", 0)
			
	else:
		savedata()
