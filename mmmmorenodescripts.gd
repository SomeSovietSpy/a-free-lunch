extends Node2D

var rain = []

func _ready():
	add_box(0, 0, 1152, 648, Color("2a2f45"))
	add_box(0, 500, 1152, 148, Color("1b1e2e"))
	add_box(780, 120, 260, 200, Color("0f1a3a"))
	for i in 40:
		rain.append(add_box(randf_range(785, 1030), randf_range(120, 300), 2, 14, Color("7f93c9")))
	add_box(780, 320, 260, 12, Color("5a4632"))
	add_box(120, 440, 320, 70, Color("6b4a35"))
	add_box(130, 420, 300, 30, Color("8fa0c0"))
	add_box(135, 405, 70, 25, Color("e0e4ee"))

func add_box(x, y, w, h, color):
	var b = ColorRect.new()
	b.position = Vector2(x, y)
	b.size = Vector2(w, h)
	b.color = color
	add_child(b)
	return b

func _process(delta):
	for drop in rain:
		drop.position.y += 400 * delta
		if drop.position.y > 306:
			drop.position.y = 120
