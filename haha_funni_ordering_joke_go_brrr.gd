extends Control

func _ready():
	$"why ts look like mc crafting table/when they v on my box so i container/will help me go to japan".visible = false


func _on_play_chess_alr_pressed() -> void:
	get_tree().change_scene_to_file("res://10hrsofpurgatory.tscn")


func _on_dont_know_larp_it_pressed() -> void:
	var help = $"why ts look like mc crafting table/when they v on my box so i container/will help me go to japan"
	help.visible = not help.visible
