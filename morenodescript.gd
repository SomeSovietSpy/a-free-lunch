extends Node2D

const SKY = Color("1c2a5c")
const WALL = Color("5a678f")
var plane

func _ready():
	z_index = -10
	add_box(0, 230, 1152, 200, SKY)
	plane = add_box(-200, 300, 90, 12, Color("e8eeff"))
	add_box(0, 176, 1152, 54, WALL)
	add_box(0, 430, 1152, 140, WALL)
	for i in 5:
		add_box(i * 278, 230, 40, 200, WALL)

func add_box(x, y, w, h, color):
	var b = ColorRect.new()
	b.position = Vector2(x, y)
	b.size = Vector2(w, h)
	b.color = color
	add_child(b)
	return b

func _process(delta):
	plane.position.x += 120 * delta
	if plane.position.x > 1300:
		plane.position = Vector2(-300, randf_range(250, 390))
