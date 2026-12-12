extends Control

@onready var credits_dimmer = $CreditsDimmer
@onready var credits_popup = $CreditsPopup

func _gui_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if credits_popup.visible:
				if not credits_popup.get_global_rect().has_point(
					get_global_mouse_position()
				):
					_close_credits()

				accept_event()

func _on_play_button_pressed():
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_settings_button_pressed():
	$SettingsPopup.visible = true

func _on_quit_button_pressed():
	get_tree().quit()

func _on_credits_button_pressed():
	credits_dimmer.show()
	credits_popup.show()

func _on_close_button_pressed():
	_close_credits()

func _close_credits():
	credits_popup.hide()
	credits_dimmer.hide()
