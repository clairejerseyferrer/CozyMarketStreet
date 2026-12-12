
extends Panel

@onready var title_label = $VBoxContainer/TitleLabel
@onready var message_text = $VBoxContainer/MessageText
@onready var dimmer = $"../MilestoneDimmer"


func show_milestone(title, message):
	title_label.text = title
	message_text.text = message

	dimmer.show()
	show()


func _input(event):
	if not visible:
		return

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if not get_global_rect().has_point(get_global_mouse_position()):
				_close_milestone()
				get_viewport().set_input_as_handled()


func _on_close_button_pressed():
	_close_milestone()


func _close_milestone():
	hide()
	dimmer.hide()
