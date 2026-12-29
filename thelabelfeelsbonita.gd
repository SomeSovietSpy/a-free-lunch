extends Label

@export var height = -50.0

func _ready():
	var box = StyleBoxFlat.new()
	box.bg_color = Color(0, 0, 0, 0.85)
	box.border_color = Color.WHITE
	box.set_border_width_all(2)
	box.set_corner_radius_all(6)
	box.content_margin_left = 12
	box.content_margin_right = 12
	box.content_margin_top = 2
	box.content_margin_bottom = 2
	add_theme_stylebox_override("normal", box)
	add_theme_font_size_override("font_size", 20)
	horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	await get_tree().process_frame
	reset_size()
	position = Vector2(-size.x / 2, height - size.y)
