extends Control

func start_job(level, scene):
	var msg = $containmycenterbro/manthisvboxissocontainer/imessage
	if Whyjoboverfun.job_level < level:
		msg.text = "You're not allowed to do that one yet. Go bribe the boss."
		return
	if Whyjoboverfun.monsterjuiced < 40:
		msg.text = "You're way too tired for this bs, go to sleep"
		return
	Whyjoboverfun.monsterjuiced -= 40
	get_tree().change_scene_to_file(scene)

func _on_mmmyummy_45_dollars_pressed() -> void:
	start_job(1, "res://dishes.tscn")

func _on_mmmyummybrokencars_pressed() -> void:
	start_job(2, "res://timetodemolish(4_glasses_of_oj).tscn")

func _on_mmmyummyfloatingwheelbarrow_pressed() -> void:
	if Whyjoboverfun.job_level >= 3 and Whyjoboverfun.sorts_left == 0:
		$containmycenterbro/manthisvboxissocontainer/imessage.text = "No more sorts today, come back tomorrow, you jobfull bum."
		return
	start_job(3, "res://whentheyconandstruct.tscn")
# (fixed on 27/12/26 ) fix the coming soon part and build the damn minigames
#looking back as im rebuilding lmao
func _on_cowardswayout_pressed() -> void:
	get_tree().change_scene_to_file("res://main_course.tscn")
