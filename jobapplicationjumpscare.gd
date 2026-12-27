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
	$containmycenterbro/manthisvboxissocontainer/imessage.text = "Coming soon man, have sum patience"
#fix the coming soon part and build the damn minigames

func _on_cowardswayout_pressed() -> void:
	get_tree().change_scene_to_file("res://main_course.tscn")
