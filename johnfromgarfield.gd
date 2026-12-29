extends Area2D

const TALK = preload("res://johnfromgarfield.dialogue")
var near = false

func _ready():
	if Whyjoboverfun.themanwhospeaksinhands:
		queue_free()
		return
	$labelmeasuseless.visible = false
	body_entered.connect(_on_enter)
	body_exited.connect(_on_exit)

func _on_enter(body):
	if body is CharacterBody2D and not Whyjoboverfun.themanwhospeaksinhands:
		near = true
		$labelmeasuseless.visible = true

func _on_exit(body):
	if body is CharacterBody2D:
		near = false
		$labelmeasuseless.visible = false

func _input(event):
	if near and not Whyjoboverfun.themanwhospeaksinhands and not Whyjoboverfun.freespeech and event is InputEventKey and event.pressed and event.keycode == KEY_E:
		$labelmeasuseless.visible = false
		Whyjoboverfun.freespeech = true
		DialogueManager.show_dialogue_balloon(TALK, "start")
		await DialogueManager.dialogue_ended
		Whyjoboverfun.freespeech = false
		Whyjoboverfun.themanwhospeaksinhands = true
		var t = create_tween()
		t.tween_property(self, "position:x", -200, 3.0)
		t.tween_callback(queue_free)
