class_name Field
extends Node2D

const WIDTH := 1152.0
const HEIGHT := 648.0
const WALL := 16.0
const PLAY_TOP := WALL
const PLAY_BOTTOM := HEIGHT - WALL
const CENTER := Vector2(WIDTH / 2.0, HEIGHT / 2.0)

const BACKGROUND_COLOR := Color(0.027, 0.043, 0.078)
const FIELD_COLOR := Color(0.047, 0.078, 0.141)
const LINE_COLOR := Color(0.114, 0.196, 0.322)

func _draw() -> void:
    draw_rect(Rect2(0.0, 0.0, WIDTH, HEIGHT), BACKGROUND_COLOR)
    var field_rect := Rect2(WALL, WALL, WIDTH - WALL * 2.0, HEIGHT - WALL * 2.0)
    draw_rect(field_rect, FIELD_COLOR)
    draw_rect(field_rect, LINE_COLOR, false, 4.0)
    draw_arc(CENTER, 70.0, 0.0, TAU, 64, LINE_COLOR, 3.0)
    var dash_y := WALL + 14.0
    while dash_y < HEIGHT - WALL - 14.0:
        draw_rect(Rect2(CENTER.x - 2.0, dash_y, 4.0, 18.0), LINE_COLOR)
        dash_y += 32.0
