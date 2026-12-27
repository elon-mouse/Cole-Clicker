extends Node

var save_path = "user://userdata.save"

# Holy youtube tutral code for files
func savedata():
	var data = {
		"coles": Cole.coles,
		"click_multiplier": Cole.clickmatplyer,
		"gavins": Gavin.gavins,
		"gavin_price": Gavin.price,
		"felixes": Felix.felixes,
		"felix_price": Felix.price,
		"ryans": Ryan.ryans,
		"ryan_price": Ryan.price,
		"arman" : Arman.armans,
		"arman_price" : Arman.price,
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
			Gavin.price = data.get("gavin_price", data.get("price", 20))
			Felix.felixes = data.get("felixes", 0)
			Felix.price = data.get("felix_price", 20)
			Ryan.ryans = data.get("ryans", 0)
			Ryan.price = data.get("ryan_price", 1000)
			Arman.armans = data.get("arman", 0)
			Arman.price = data.get("arman_price", 10000)
			Cole.clickmatplyer = data.get("click_multiplier", 1 + Gavin.gavins + 10 * Felix.felixes)
	else:
		savedata()
