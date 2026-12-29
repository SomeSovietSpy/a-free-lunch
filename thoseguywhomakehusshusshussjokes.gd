extends Area2D

@export var talk: DialogueResource
var near = false

func _ready():
	body_entered.connect(_on_enter)
	body_exited.connect(_on_exit)

#haha i just realized that func sounds like... phonk!

func _on_enter(body):
	if body is CharacterBody2D:
		near = true

func _on_exit(body):
	if body is CharacterBody2D:
		near = false

func _input(event):
	if near and not Whyjoboverfun.freespeech and event is InputEventKey and event.pressed and event.keycode == KEY_E:
		Whyjoboverfun.freespeech = true
		DialogueManager.show_dialogue_balloon(talk, "start")
		await DialogueManager.dialogue_ended
		Whyjoboverfun.freespeech = false
		
