extends Panel

func _on_cancel_button_pressed():
	visible = false
	get_parent().get_node("ConfirmationDimmer").hide()

func _on_yes_button_pressed():
	if not _delete_save():
		return

	get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")

func _delete_save() -> bool:
	var file_path = "user://save.json"

	if not FileAccess.file_exists(file_path):
		return true

	var dir = DirAccess.open("user://")

	if dir == null:
		push_error(
			"ConfirmPopup: Failed to access save directory. Error: "
			+ error_string(DirAccess.get_open_error())
		)
		return false

	var error = dir.remove("save.json")

	if error != OK:
		push_error(
			"ConfirmPopup: Failed to delete save file. Error: "
			+ error_string(error)
		)
		return false

	return true
