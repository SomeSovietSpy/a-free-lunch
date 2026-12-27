extends Control

func _ready():
	update_screen()

func update_screen():
	$VBoxContainer/sun.text = "Day " + str(Whyjoboverfun.day)
	$VBoxContainer/pls.text = "Money: $" + str(Whyjoboverfun.cashcow) + "/ $" + str(Whyjoboverfun.returncost)
	$VBoxContainer/monster.text = "Energy: " + str(Whyjoboverfun.monsterjuiced)

func thisistheendgame(words):
	$VBoxContainer/Message.text = words
	$VBoxContainer/jobjobjob.disabled = true
	$VBoxContainer/mimimimi.disabled = true

func _on_jobjobjob_pressed() -> void:
	if Whyjoboverfun.monsterjuiced < 40:
		$VBoxContainer/Message.text = "You're way too tired, hit the hay alr!"
		return
	Whyjoboverfun.cashcow += 55
	Whyjoboverfun.monsterjuiced -= 40
	$VBoxContainer/Message.text = "wow, thats some moolah (+$55!)"
	update_screen()
	if Whyjoboverfun.cashcow >= Whyjoboverfun.returncost:
		thisistheendgame("You got your ticket back home!")

func _on_mimimimi_pressed():
	if Whyjoboverfun.day == Whyjoboverfun.deadline:
		thisistheendgame("ran out of time, enjoy your new life here! (if you survive)")
		return
	Whyjoboverfun.day += 1
	if Whyjoboverfun.cashcow >= 25:
		Whyjoboverfun.cashcow -= 25
		Whyjoboverfun.monsterjuiced = 100
		$VBoxContainer/Message.text ="You got a goodnight's sleep, and some yummy food, but at what cost? $25."
	else:
		Whyjoboverfun.monsterjuiced = 50
		$VBoxContainer/Message.text ="Well, you didnt have the money for a room, or food for that matter, so you slept outside, and might have eaten a few cockroaches in your slumber."
	update_screen()
