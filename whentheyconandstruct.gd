extends Control

const MATS = ["brick", "plank", "pipe", "cement", "nails"]
const JUNK = ["gym sock", "pigeon", "cat", "phone", "sandwich"]
var is_good = false
var done = 0
var oohmoolahmoolah = 0

func _ready():
	$helpmepls.text = "Press A for Junk           Press D for Materials"
	$helpmepls.position = Vector2(0, 580)
	$helpmepls.size = Vector2(1152, 40)
	$helpmepls.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	$invent_my_ory.position = Vector2(0, 260)
	$invent_my_ory.size = Vector2(1152, 100)
	$invent_my_ory.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	$invent_my_ory.add_theme_font_size_override("font_size", 80)
	$wheelthebarrow.color = Color("c0392b")
	$im_in_2_secs.timeout.connect(next_load)
	next_load()

func next_load():
	if Whyjoboverfun.sorts_left == 0:
		$im_in_2_secs.stop()
		var words = ""
		if oohmoolahmoolah == 0:
			words = "Nothing done, what more can I expect from you."
		elif oohmoolahmoolah <= 100:
			words = "Mediocrely horrid, also yes mediocrely is a real word."
		elif oohmoolahmoolah < 250:
			words = "Still not properly doing your job, no praise for you."
		else:
			words = "If you're expecting praise because I gave it to you when you were washing dishes, it was only because I had some pity for you then."
		Whyjoboverfun.newsnewsreadallaboutit = words + " ( +$" + str(oohmoolahmoolah) + ")"
		imfadingaway.go("res://main_course.tscn")
		return
	Whyjoboverfun.sorts_left -= 1
	done = 0
	$im_in_2_secs.start(6 + Whyjoboverfun.sorts_left - 1)
	new_item()

func new_item():
	is_good = randf() < 0.5
	if is_good:
		$invent_my_ory.text = MATS.pick_random()
	else:
		$invent_my_ory.text = JUNK.pick_random()

func sort_item(picked_good):
	if picked_good != is_good:
		$whateverimessageisonandroid.text = "Nuh uh, wrong choice buddy, you just wasted a load."
		next_load()
		return
	done +=1
	if done == 8:
		Whyjoboverfun.cashcow += 25
		oohmoolahmoolah += 25
		$whateverimessageisonandroid.text = "You just got 25 whole dollars!"
		next_load()
	else:
		new_item()

func _input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_RIGHT or event.keycode == KEY_D:
			sort_item(true)
		elif event.keycode == KEY_LEFT or event.keycode == KEY_A:
			sort_item(false)

func _process(_delta):
	$wheelthebarrow.position.y = lerp(50.0, 500.0, $im_in_2_secs.time_left / $im_in_2_secs.wait_time)
	$inform_me_about_the_trip_alr.text = "Sorted: " + str(done) + " /8   Loads left: " + str(Whyjoboverfun.sorts_left) + "   Money: $" + str(Whyjoboverfun.cashcow)
