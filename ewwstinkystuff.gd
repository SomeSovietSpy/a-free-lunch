extends ColorRect

signal cleaned
var gone = false

func _on_gui_input(event):
	if gone:
		return
	if event is InputEventMouseMotion:
		modulate.a -= 0.04
		if modulate.a <= 0:
			gone = true
			cleaned.emit()
			queue_free()
