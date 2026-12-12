extends Control

@onready var settings_panel = $SettingsPanel
@onready var background_dimmer = $BackgroundDimmer
@onready var confirmation_dimmer = $ConfirmationDimmer
@onready var confirm_popup = $ConfirmPopup

func _ready():
	$SettingsPanel/MenuContainer/MusicToggle.set_pressed_no_signal(
		AudioManager.music_enabled
	)
	$SettingsPanel/MenuContainer/SfxToggle.set_pressed_no_signal(
		AudioManager.sfx_enabled
	)

func _gui_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

			if confirm_popup.visible:
				if not confirm_popup.get_global_rect().has_point(
					get_global_mouse_position()
				):
					confirm_popup.hide()
					confirmation_dimmer.hide()

				accept_event()
				return

			if not settings_panel.get_global_rect().has_point(
				get_global_mouse_position()
			):
				hide()
				accept_event()

func _on_music_toggle_toggled(button_pressed):
	AudioManager.toggle_music(button_pressed)

func _on_sfx_toggle_toggled(button_pressed):
	AudioManager.toggle_sfx(button_pressed)

func _on_close_button_pressed():
	hide()

func _on_reset_button_pressed():
	confirmation_dimmer.show()
	confirm_popup.show()

func _on_main_menu_button_pressed():
	get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")
