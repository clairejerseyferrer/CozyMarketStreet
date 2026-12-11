extends Node

const SAVE_PATH = "user://save.json"

func save_game(data: Dictionary) -> bool:
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)

	if file == null:
		push_error(
			"SaveManager: Failed to open save file. Error: "
			+ error_string(FileAccess.get_open_error())
		)
		return false

	var json_text = JSON.stringify(data)
	file.store_string(json_text)

	var error = file.get_error()
	file.close()

	if error != OK:
		push_error(
			"SaveManager: Failed to write save file. Error: "
			+ error_string(error)
		)
		return false

	return true


func load_game() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		return {}

	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)

	if file == null:
		push_error(
			"SaveManager: Failed to open save file. Error: "
			+ error_string(FileAccess.get_open_error())
		)
		return {}

	var json_text = file.get_as_text()
	file.close()

	var json = JSON.new()
	var parse_error = json.parse(json_text)

	if parse_error != OK:
		push_warning(
			"SaveManager: Invalid save file at line "
			+ str(json.get_error_line())
			+ ". "
			+ json.get_error_message()
		)
		return {}

	if typeof(json.data) != TYPE_DICTIONARY:
		push_warning("SaveManager: Save data is not a valid dictionary.")
		return {}

	return json.data
