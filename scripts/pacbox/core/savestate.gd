class_name SaveState

func check_if_save_exists() -> bool:
	return FileAccess.file_exists(PACBox.params.save_location)

func save_state() -> void:
	var save_contents = _create_save_contents()
	_write_to_file(save_contents)

func _create_save_contents() -> Dictionary:
	return {
		"current_room_path": PACBox.current_room_path,
		"flags": PACBox.flags.flags
	}

func _write_to_file(save_contents: Dictionary) -> void:
	var file = FileAccess.open(PACBox.params.save_location, FileAccess.WRITE)
	file.store_string(var_to_str(save_contents))
	file.close()

func load_state() -> void:
	
	if not FileAccess.file_exists(PACBox.params.save_location):
		print("ERROR: Tried to load missing savestate file! Canceling load")
		return
	
	var save_contents = _read_from_file()
	_load_save(save_contents)

func _read_from_file() -> Dictionary:
	
	var file = FileAccess.open(PACBox.params.save_location, FileAccess.READ)
	var data = str_to_var(file.get_as_text())
	file.close()
	
	return data.duplicate()

func _load_save(save_contents: Dictionary) -> void:
	
	if "current_room_path" in save_contents and save_contents["current_room_path"] is String:
		PACBox.current_room_path = save_contents["current_room_path"]
	else:
		print("ERROR: Invalid room path read from loaded save; skipping room path load")
	
	if "flags" in save_contents and save_contents["flags"] is Dictionary:
		PACBox.flags.flags = save_contents["flags"]
	else:
		print("ERROR: Invalid flags read from loaded save; skipping flags load")
