extends Node
var day = 1
var deadline = 10
var cashcow = 0
var returncost = 725
var monsterjuiced = 100
var job_level = 0
var sorts_left = 10
var themanwhospeaksinhands = false
var freespeech = false
var refused_boss = false
var street_x = 200

func say(words):
	if themanwhospeaksinhands:
		return words
	var out = ""
	for c in words:
		if c == " ":
			out += " "
		else:
			out += char(0x13000 + (c.unicode_at(0) * 7) % 1000)
	return out

func narrate(part):
	freespeech = true
	DialogueManager.show_dialogue_balloon(load("res://narratemylifestory.dialogue"), part)
	await DialogueManager.dialogue_ended
	freespeech = false
