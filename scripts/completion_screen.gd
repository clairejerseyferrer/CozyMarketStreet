extends TextureRect

func show_completion():
	visible = true


func _on_restart_button_pressed():
	if FileAccess.file_exists("user://save.json"):
		var dir = DirAccess.open("user://")

		if dir == null:
			push_error(
				"CompletionScreen: Failed to access save directory. Error: "
				+ error_string(DirAccess.get_open_error())
			)
			return

		var error = dir.remove("save.json")

		if error != OK:
			push_error(
				"CompletionScreen: Failed to delete save file. Error: "
				+ error_string(error)
			)
			return

	get_tree().reload_current_scene()


func _on_title_button_pressed():
	get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")
