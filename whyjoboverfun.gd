extends Node
var day = 1
var deadline = 10
var cashcow = 0
var returncost = 725
var monsterjuiced = 100
var job_level = 0
var sorts_left = 10
var themanwhospeaksinhands = false
var freespeech = false
var refused_boss = false
var street_x = 200
var newsnewsreadallaboutit = ""


func say(words):
	if themanwhospeaksinhands:
		return words
	var out = ""
	for c in words:
		if c == " ":
			out += " "
		else:
			out += char(0x13000 + (c.unicode_at(0) * 7) % 1000)
	return out

func narrate(part):
	freespeech = true
	DialogueManager.show_dialogue_balloon(load("res://narratemylifestory.dialogue"), part)
	await DialogueManager.dialogue_ended
	freespeech = false

func phoenix():
	day = 1
	cashcow = 0
	monsterjuiced = 100
	job_level= 0
	sorts_left = 10
	themanwhospeaksinhands = false
	refused_boss = false
	street_x = 200
	newsnewsreadallaboutit = ""

func _enter_tree():
	var theme = ThemeDB.get_project_theme()
	theme.set_stylebox("normal", "Button", make_box("1b2444", "7f93c9"))
	theme.set_stylebox("hover", "Button", make_box("2c3a66", "ff8a1f"))
	theme.set_stylebox("pressed", "Button", make_box("0b1020", "ff8a1f"))
	theme.set_stylebox("disabled", "Button", make_box("15181f", "3a3f4c"))
	theme.set_stylebox("focus", "Button", StyleBoxEmpty.new())
	get_tree().node_added.connect(tidy)

func make_box(inside, edge):
	var box = StyleBoxFlat.new()
	box.bg_color = Color(inside)
	box.border_color = Color(edge)
	box.set_border_width_all(3)
	box.set_corner_radius_all(8)
	box.set_content_margin_all(12)
	return box

func tidy(node):
	var list = node.get_parent()
	if not list is VBoxContainer:
		return
	if node is Button:
		node.custom_minimum_size.x = 320
		node.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		node.pressed.connect(timetoparty.play.bind("click"))
	elif node is Label and list.get_parent() is CenterContainer:
		node.custom_minimum_size = Vector2(700, 80)
		node.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		node.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		node.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
