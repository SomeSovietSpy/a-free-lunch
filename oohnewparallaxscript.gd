extends Parallax2D

@export var speed = 0.3
@export var shade = Color(0.25, 0.32, 0.55)
@export var tallest = 380
@export var layer_order = -10

func _ready():
	scroll_scale = Vector2(speed, 1)
	z_index = layer_order
	var x = -200.0
	while x < 4000 * speed + 1400:
		var b = ColorRect.new()
		b.size = Vector2(randf_range(80, 200), randf_range(150, tallest))
		b.position = Vector2(x, 570 - b.size.y)
		b.color = shade
		add_child(b)
		x += b.size.x + randf_range(-20, 60)
