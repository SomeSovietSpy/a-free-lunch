extends Node
var day = 1
var deadline = 10
var cashcow = 20
var returncost = 725
var monsterjuiced = 100
var has_sticker = false
var sorts_left = 10
var themanwhospeaksinhands = false
var freespeech = false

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
