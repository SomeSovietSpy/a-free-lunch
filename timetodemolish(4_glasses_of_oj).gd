extends Control

const CAR_NAMES = {
	"redfish": "The Red Car",
	"bluefish": "The Blue Car",
	"greenfish": "The Green Car",
	"pinkfish": "The Pink Car",
	"limefish": "The Lime Car",
	"purplefish": "The Purple Car",
	"orangefish": "The Orange Car",
	"blackfish": "The Black Car",
}

var target_me
var held = null
var crushed = 0
var oopsiessillyme = 0

func _ready():
	var vroom_vrooms = $vroomvroom.get_children()
	vroom_vrooms.shuffle()
	for i in vroom_vrooms.size():
		vroom_vrooms[i].position = Vector2(80 + (i % 4) * 200, 250 + (i / 4) * 180)
	$keepwatchbuddyboy.timeout.connect(time_up)
	pick_target()

func time_up():
	finish(crushed * 15)

func pick_target():
	var vroom_vrooms = $vroomvroom.get_children()
	if vroom_vrooms.is_empty():
		time_up()
		return
	target_me = vroom_vrooms.pick_random()
	$thatonestorewiththebigredball.text = "CRUSH: " + CAR_NAMES[str(target_me.name)]

func finish(pay):
	$keepwatchbuddyboy.stop()
	Whyjoboverfun.cashcow += pay
	var words = ""
	if oopsiessillyme >= 3:
		words = "So all the cars you crushed were the wrong ones? Are you here just to smash or what?"
	elif oopsiessillyme == 2:
		words = "Well, two guys just lost their last 5 years of hard work."
	elif oopsiessillyme == 1:
		words = "One of those was my mother's, I think."
	elif crushed == 0:
		words = "You crushed absolutely nothing, but at least that means you didn't pick any wrong ones."
	elif crushed <= 2:
		words = "Ehh, crushed a couple. Still missed some."
	else:
		words = "What? You want appreciation for doing your own job?"
	Whyjoboverfun.newsnewsreadallaboutit = words + " ( +$" + str(pay) + ")"
	imfadingaway.go("res://main_course.tscn")

func _process(_delta):
	var mouse = get_global_mouse_position()
	$mag_neato.global_position = mouse - $mag_neato.size / 2
	if held != null:
		held.global_position = mouse + Vector2(-held.size.x / 2, 15)
	$"timeleft(tilltheveryend)".text = "Time: " + str(ceili($keepwatchbuddyboy.time_left))
	$SCORREEEEEEEEEE.text = "Crushed: " + str(crushed) + " /3"

func _input(event):
	if event is InputEventMouseButton and event.pressed:
		var mouse = get_global_mouse_position()
		if held == null:
			for car in $vroomvroom.get_children():
				if car.get_global_rect().has_point(mouse):
					held = car
					return
		elif $crushthecan.get_global_rect().has_point(mouse):
			crush(held)
		else:
			held = null

func crush(car):
	held = null
	$vroomvroom.remove_child(car)
	car.queue_free()
	if car == target_me:
		crushed += 1
		timetoparty.play("jobwelldone")
		if crushed == 3:
			finish(55)
		else:
			pick_target()
	else:
		Whyjoboverfun.cashcow = max(0, Whyjoboverfun.cashcow - 15)
		$thatonestorewiththebigredball.text = "You demolished the WRONG CAR! Say goodbye to $15! Crush: " + CAR_NAMES[str(target_me.name)]
		oopsiessillyme += 1
		timetoparty.play("error")
