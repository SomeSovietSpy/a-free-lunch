extends Area2D

@export_file("*.tscn") var goes_to
@export var needs_man = false
@export var needs_boss = false
var near = false

func _ready():
	show_label(false)
	body_entered.connect(_on_enter)
	body_exited.connect(_on_exit)

func show_label(yes):
	for child in get_children():
		if child is Label:
			child.visible = yes

func _on_enter(body):
	if body is CharacterBody2D:
		near = true
		show_label(true)

func _on_exit(body):
	if body is CharacterBody2D:
		near = false
		show_label(false)

func _input(event):
	if near and not Whyjoboverfun.freespeech and event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_E:
		if needs_man and not Whyjoboverfun.themanwhospeaksinhands:
			show_label(false)
			Whyjoboverfun.narrate("locked_door")
			return
		if needs_boss and Whyjoboverfun.job_level < 1:
			show_label(false)
			Whyjoboverfun.narrate("jobless_bum")
			return
		if needs_boss:
			Whyjoboverfun.street_x = position.x
		timetoparty.play("door")
		imfadingaway.go(goes_to)
