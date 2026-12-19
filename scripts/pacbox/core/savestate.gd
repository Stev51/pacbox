class_name SaveState

static func check_if_save_exists() -> bool:
	return FileAccess.file_exists(Parameters.save_location)

static func _save_state() -> void:
	var save_contents = _create_save_contents()
	_write_to_file(save_contents)

static func _create_save_contents() -> Dictionary:
	return {
		"current_room_id": PACBox.current_room_id,
		"flags": Flags.flags
	}

static func _write_to_file(save_contents: Dictionary) -> void:
	var file = FileAccess.open(Parameters.save_location, FileAccess.WRITE)
	file.store_string(var_to_str(save_contents))
	file.close()

static func _load_state() -> void:
	
	if not FileAccess.file_exists(Parameters.save_location):
		print("ERROR: Tried to load missing savestate file! Canceling load")
		return
	
	var save_contents = _read_from_file()
	_load_save(save_contents)

static func _read_from_file() -> Dictionary:
	
	var file = FileAccess.open(Parameters.save_location, FileAccess.READ)
	var data = str_to_var(file.get_as_text())
	file.close()
	
	return data.duplicate()

static func _load_save(save_contents: Dictionary) -> void:
	
	if "current_room_id" in save_contents and save_contents["current_room_id"] is String:
		PACBox.current_room_id = save_contents["current_room_id"]
	else:
		print("ERROR: Invalid room path read from loaded save; skipping room path load")
	
	if "flags" in save_contents and save_contents["flags"] is Dictionary:
		Flags.flags = save_contents["flags"]
	else:
		print("ERROR: Invalid flags read from loaded save; skipping flags load")
