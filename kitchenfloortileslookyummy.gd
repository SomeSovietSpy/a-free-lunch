extends WidowMaker

var bubbles = []
var drip

func _ready():
	add_box(0, 0, 1152, 648, Color("2b3a4f"))
	for x in 12:
		for y in 5:
			add_box(x * 98, y * 98, 92, 92, Color("35475f"))
	add_box(0, 480, 1152, 168, Color("59402f"))
	add_box(326, 440, 500, 190, Color("7d8ba0"))
	add_box(346, 460, 460, 150, Color("3f6f9c"))
	add_box(850, 250, 24, 200, Color("aab4c4"))
	add_box(790, 250, 84, 24, Color("aab4c4"))
	drip = add_box(798, 274, 8, 12, Color("9fd0ff"))
	for i in 20:
		bubbles.append(add_box(randf_range(340, 800), randf_range(100, 600), 8, 8, Color(1, 1, 1, 0.3)))

func _process(delta):
	drip.position.y += 300 * delta
	if drip.position.y > 600:
		drip.position.y = 274
	for b in bubbles:
		b.position.y -= 40 * delta
		if b.position.y < 60:
			b.position = Vector2(randf_range(340, 800), 600)
