extends Node

var cursor_normal = preload("res://art/cursors/cursor_normal.png")
var cursor_hover = preload("res://art/cursors/cursor_hover.png")
var cursor_click = preload("res://art/cursors/cursor_click.png")
var hovered_button = null

func _ready():
	set_cursor(cursor_normal)

func set_cursor(cursor: Texture2D) -> void:
	Input.set_custom_mouse_cursor(
		cursor,
		Input.CURSOR_ARROW,
		Vector2.ZERO
	)
