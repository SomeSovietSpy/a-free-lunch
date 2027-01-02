class_name WidowMaker
extends Node2D

func add_box(x, y, w, h, color):
	var b = ColorRect.new()
	b.position = Vector2(x, y)
	b.size = Vector2(w, h)
	b.color = color
	add_child(b)
	return b
