extends Node2D

# Called when the node enters the scene tree for the first time.
func _draw() -> void:
	var color := Color.WHITE
	draw_line(Vector2(-15, 0), Vector2(10, 0), color, 3.0)
	var tip := Vector2(18, 0)
	var left := Vector2(8, -6)
	var right := Vector2(8, 6)
	draw_polygon(PackedVector2Array([tip, left, right]), PackedColorArray([color]))
