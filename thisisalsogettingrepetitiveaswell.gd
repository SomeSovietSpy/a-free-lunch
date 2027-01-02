extends WidowMaker

var sparks = []

func _ready():
	add_box(0, 0, 1152,648, Color("141a30"))
	add_box(900, 60, 70, 70, Color("e8e2c0"))
	for i in 26:
		var h = randf_range(60, 220)
		add_box(i * 46 - 10, 540 - h, randf_range(40, 90), h, Color("232b45"))
	add_box(0, 540, 1152, 108, Color("3a3330"))
	for i in 15:
		sparks.append(add_box(randf_range(930, 1110), randf_range(200, 540), 4, 4, Color("ff8a1f")))

func _process(delta):
	for s in sparks:
		s.position += Vector2(randf_range(-60, 60), -120) * delta
		if s.position.y < 150:
			s.position = Vector2(randf_range(930, 1110), 540)
