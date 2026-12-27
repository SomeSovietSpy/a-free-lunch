extends Control

const EWGUNK = preload("res://ewwstinkystuff.tscn")
var plates = 0
var gunk_survived = 0

func finish():
	$gottagofast.stop()
	Whyjoboverfun.cashcow += plates * 9
	get_tree().change_scene_to_file("res://main_course.tscn")

func new_plate():
	gunk_survived = 4
	for i in 4:
		var g = EWGUNK.instantiate()
		g.postion = Vector2(randf_range(0, 340), randf_range(0, 390))
		g.cleaned.connect(_on_gunk_cleaned)
		$mmmplasticplate.addchild(g)
func _ready():
	$gottagofast.timeout.connect(finish)
	new_plate()

func _on_gunk_cleaned():
	gunk_survived -= 1
	if gunk_survived == 0:
		plates += 1
		if plates == 5:
			finish()
	else:
		new_plate()
