extends Node

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

func play(sound):
	var speaker = AudioStreamPlayer.new()
	speaker.stream = load("res://sounds/" + sound + ".ogg")
	add_child(speaker)
	speaker.finished.connect(speaker.queue_free)
	speaker.play()
