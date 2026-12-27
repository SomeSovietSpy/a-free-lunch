extends Control

const MATS = ["brick", "plank", "pipe", "cement", "nails"]
const JUNK = ["gym sock", "pigeon", "cat", "phone", "sandwich"]
var is_good = false
var done = 0

func _ready():
	$im_in_2_secs.timeout.connect(next_load)
	next_load()

func next_load():
	if Whyjoboverfun.sorts_left == 0:
		$im_in_2_secs.stop()
		get_tree().change_scene_to_file("res://main_course.tscn")
		return
	Whyjoboverfun.sorts_left -= 1
	done = 0
	$Timer.start(6 + Whyjoboverfun.sorts_left - 1)
	new_item()

func new_item():
	is_good = randf() < 0.5
	if is_good:
		$invent_my_ory.text = MATS.pick_random()
	else:
		$invent_my_ory.text = JUNK.pick_random()
