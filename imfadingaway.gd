extends CanvasLayer

var black = ColorRect.new()
var busy = false

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	layer = 100
	black.color = Color.BLACK
	black.modulate.a = 0
	black.mouse_filter = Control.MOUSE_FILTER_IGNORE
	black.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(black)

func go(scene):
	if busy:
		return
	busy = true
	get_tree().paused = true
	var t = create_tween()
	t.tween_property(black, "modulate:a", 1.0, 0.3)
	await t.finished
	get_tree().change_scene_to_file(scene)
	get_tree().paused = false
	t = create_tween()
	t.tween_property(black, "modulate:a", 0.0, 0.3)
	await t.finished
	busy = false
