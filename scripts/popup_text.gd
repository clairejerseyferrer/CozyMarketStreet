extends Label

var speed = 60

func start(new_text, color):
	text = new_text
	modulate = color

	var tween = create_tween()
	tween.set_parallel(true)

	tween.tween_property(
		self,
		"position:y",
		position.y - speed * 0.8,
		0.8
	)

	tween.tween_property(
		self,
		"modulate:a",
		0.0,
		0.8
	)

	tween.chain().tween_callback(queue_free)
