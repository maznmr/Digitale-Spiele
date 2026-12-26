extends Node2D

# simple grid so you can see that you move (real art comes later)


func _draw():
	for i in range(-5120, 5121, 128):
		draw_line(Vector2(i, -5120), Vector2(i, 5120), Color(1, 1, 1, 0.08), 2.0)
		draw_line(Vector2(-5120, i), Vector2(5120, i), Color(1, 1, 1, 0.08), 2.0)
