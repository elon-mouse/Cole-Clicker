extends Node

var save_path = "user://userdata.save"

# Holy youtube tutral code for files
func savedata():
	var data = {
		"coles": Cole.coles,
		"gavins": Gavin.gavins,
		"felixes": Felix.felixes,
		"felix_price": Felix.price,
		"price": Gavin.price,
		"click_multiplier": Cole.clickmatplyer,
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
			Gavin.gavins = data.get("gavins", 0)
			Gavin.price = data.get("price", 20)
			Felix.felixes = data.get("felixes", 0)
			Felix.price = data.get("felix_price", 20)
			Cole.clickmatplyer = data.get("click_multiplier", 1 + Gavin.gavins + Felix.felixes)
			
	else:
		savedata()
