extends Control



func _on_mmmyummy_45_dollars_pressed() -> void:
	if Whyjoboverfun.monsterjuiced < 40:
		$containmycenterbro/manthisvboxissocontainer/imessage.text = "You're way too tired for this bs, go to sleep"
		return
	Whyjoboverfun.monsterjuiced -= 40
	get_tree().change_scene_to_file("res://dishes.tscn")


func _on_mmmyummybrokencars_pressed() -> void:
	if Whyjoboverfun.monsterjuiced < 40:
		$containmycenterbro/manthisvboxissocontainer/imessage.text = "You're way too tired for this bs, go to sleep"
		return
	Whyjoboverfun.monsterjuiced -= 40
	get_tree().change_scene_to_file("res://timetodemolish(4_glasses_of_oj).tscn")

func _on_mmmyummyfloatingwheelbarrow_pressed() -> void:
	var msg = $containmycenterbro/manthisvboxissocontainer/imessage
	if not Whyjoboverfun.has_sticker:
		if Whyjoboverfun.cashcow < 120:
			msg.text = "No boss sticker, no job. It's $120 tho, goodluck with that!."
		else:
			Whyjoboverfun.cashcow -= 120
			Whyjoboverfun.has_sticker = true
			msg.text = "sticker bought! and mb for judging you. Click again to start working."
		return
	if Whyjoboverfun.sorts_left == 0:
		msg.text = "No more sorts today, come back tomorrow, you jobfull bum."
		return
	if Whyjoboverfun.monsterjuiced < 40:
		msg.text = "You're way too tired for this bs, go to sleep"
		return
	Whyjoboverfun.monsterjuiced -= 40
	get_tree().change_scene_to_file("res://whentheyconandstruct.tscn")
# (fixed on 27/12/26 ) fix the coming soon part and build the damn minigames

func _on_cowardswayout_pressed() -> void:
	get_tree().change_scene_to_file("res://main_course.tscn")
