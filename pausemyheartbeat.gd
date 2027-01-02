extends CanvasLayer

var shade = ColorRect.new()
var middle = CenterContainer.new()
var list = VBoxContainer.new()

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	layer = 90
	visible = false
	shade.color = Color(0, 0, 0, 0.7)
	add_child(shade)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(middle)
	middle.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	middle.add_child(list)
	add_button("Keep Suffering", toggle)
	add_button("Go to Menu", cowardice)

func add_button(words, action):
	var b = Button.new()
	b.text = words
	b.pressed.connect(action)
	list.add_child(b)

func toggle():
	visible = not visible
	get_tree().paused = visible

func cowardice():
	toggle()
	Whyjoboverfun.phoenix()
	imfadingaway.go("res://haha_funni_ordering_joke_go_brrr.tscn")

func _input(event):
	if event.is_action_pressed("ui_cancel") and not Whyjoboverfun.freespeech and not imfadingaway.busy:
		toggle()
