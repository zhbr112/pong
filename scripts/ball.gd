class_name Ball
extends Node2D

const RADIUS := 10.0

var velocity := Vector2.ZERO

func _draw() -> void:
    draw_circle(Vector2.ZERO, RADIUS + 9.0, Color(1.0, 1.0, 1.0, 0.05))
    draw_circle(Vector2.ZERO, RADIUS + 4.0, Color(1.0, 1.0, 1.0, 0.12))
    draw_circle(Vector2.ZERO, RADIUS, Color(1.0, 1.0, 1.0))

func get_rect() -> Rect2:
    return Rect2(position - Vector2(RADIUS, RADIUS), Vector2(RADIUS, RADIUS) * 2.0)
