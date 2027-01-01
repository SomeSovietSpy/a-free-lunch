extends Parallax2D

func _ready():
	scroll_scale = Vector2(1.4, 1)
	z_index = 50
	var x = 0.0
	while x < 5300:
		add_shadowfromsonic(x, 740, randf_range(150, 350), 100)
		if randf() < 0.4:
			add_shadowfromsonic(x, 300, 14, 540)
			add_shadowfromsonic(x -20, 290, 54, 16)
		x += randf_range(300, 600)

func add_shadowfromsonic(x, y, w, h):
			var b = ColorRect.new()
			b.position = Vector2(x, y)
			b.size = Vector2(w, h)
			b.color = Color.BLACK
			add_child(b)
