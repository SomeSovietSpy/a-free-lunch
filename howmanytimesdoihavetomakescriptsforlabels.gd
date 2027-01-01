extends Label

func _ready():
	var box = StyleBoxFlat.new()
	box.bg_color = Color(0, 0, 0, 0.85)
	box.border_color = Color.GHOST_WHITE
	box.set_border_width_all(2)
	box.set_corner_radius_all(6)
	box.set_content_margin_all(12)
	add_theme_stylebox_override("normal", box)
	add_theme_font_size_override("font_size", 28)
	horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	custom_minimum_size.x = 600
	grow_horizontal = Control.GROW_DIRECTION_BOTH
	set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP, Control.PRESET_MODE_MINSIZE, 20)

func _process(_delta):
	visible = text != ""
