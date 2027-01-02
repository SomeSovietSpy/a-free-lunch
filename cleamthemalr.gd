extends Control

const EWGUNK = preload("res://ewwstinkystuff.tscn")
var plates = 0
var gunk_survived = 0

func finish():
	$gottagofast.stop()
	Whyjoboverfun.cashcow += plates * 9
	var words = ""
	if plates == 0:
		words = "Oh my god, you didn't even clean a single one. Were you AFK or what?"
	elif plates <= 2:
		words = "You managed to do like two at best. Impressive if you were playing with one toe, bonkers for anything else."
	elif plates <= 4:
		words = "Huh, you did some, but looks like some customers are gonna be eating off filth. Ehh, what are they gonna do anyways? Complain?"
	else:
		words = "Well, at least now we know nobody's going to try and sue us."
	Whyjoboverfun.newsnewsreadallaboutit = words + " ( +$" + str(plates * 9) + ")"
	imfadingaway.go("res://main_course.tscn")

func new_plate():
	gunk_survived = 4
	for i in 4:
		var g = EWGUNK.instantiate()
		g.position = Vector2(randf_range(0, 340), randf_range(0, 340))
		g.cleaned.connect(_on_gunk_cleaned)
		$mmmplasticplate.add_child(g)
func _ready():
	$gottagofast.timeout.connect(finish)
	new_plate()

func _on_gunk_cleaned():
	gunk_survived -= 1
	if gunk_survived == 0:
		plates += 1
		timetoparty.play("jobwelldone")
		if plates == 5:
			finish()
		else:
			new_plate()

func _process(_delta):
	$gonnamakesureyougofast.text = "Time: " + str(ceili($gottagofast.time_left))
	$w_counter.text = "Plates: " + str(plates) + " /5"
