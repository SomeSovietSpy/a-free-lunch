extends Control

var game_over_boohoo = false

func _ready():
	update_screen()
	$imjustrealizingiforgottonamethisone.text = Whyjoboverfun.newsnewsreadallaboutit
	Whyjoboverfun.newsnewsreadallaboutit = ""
	if Whyjoboverfun.cashcow >= Whyjoboverfun.returncost:
		thisistheendgame("You're going back home!!!!")

func update_screen():
	$manwasijustlazyhere/sun.text = "Day " + str(Whyjoboverfun.day)
	$manwasijustlazyhere/pls.text = "Money: $" + str(Whyjoboverfun.cashcow) + "/ $" + str(Whyjoboverfun.returncost)
	$manwasijustlazyhere/monster.text = "Energy: " + str(Whyjoboverfun.monsterjuiced)

func thisistheendgame(words):
	game_over_boohoo = true
	$imjustrealizingiforgottonamethisone.text = words
	$manwasijustlazyhere/nolongerjobjobjob.text = "Wanna play again? Click here."
	$manwasijustlazyhere/mimimimi.disabled = true

func _on_jobjobjob_pressed() -> void:
	if game_over_boohoo:
		Whyjoboverfun.phoenix()
		get_tree().change_scene_to_file("res://haha_funni_ordering_joke_go_brrr.tscn")
		return
	Whyjoboverfun.street_x = 1675
	get_tree().change_scene_to_file("res://roadkill.tscn")

func _on_mimimimi_pressed():
	if Whyjoboverfun.day == Whyjoboverfun.deadline:
		thisistheendgame("ran out of time, enjoy your new life here!\n(if you survive)")
		return
	Whyjoboverfun.day += 1
	Whyjoboverfun.sorts_left = 10
	if Whyjoboverfun.cashcow >= 25:
		Whyjoboverfun.cashcow -= 25
		Whyjoboverfun.monsterjuiced = 100
		$imjustrealizingiforgottonamethisone.text ="You got a good night's sleep, and some yummy food, but at what cost? $25."
	else:
		Whyjoboverfun.monsterjuiced = 50
		$imjustrealizingiforgottonamethisone.text ="Well, you didn't have the money for a room, or food for that matter, so you slept outside, and might have eaten a few cockroaches in your slumber."
	update_screen()
