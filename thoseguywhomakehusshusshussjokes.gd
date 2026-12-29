extends Area2D

@export var talk: DialogueResource
var near = false

func _ready():
	show_label(false)
	body_entered.connect(_on_enter)
	body_exited.connect(_on_exit)

#haha i just realized that func sounds like... phonk!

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
	if near and not Whyjoboverfun.freespeech and event is InputEventKey and event.pressed and event.keycode == KEY_E:
		show_label(false)
		Whyjoboverfun.freespeech = true
		DialogueManager.show_dialogue_balloon(talk, "start")
		await DialogueManager.dialogue_ended
		Whyjoboverfun.freespeech = false
