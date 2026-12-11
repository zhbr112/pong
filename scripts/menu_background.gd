extends Node2D

const WIDTH := 1152.0
const HEIGHT := 648.0
const BACKGROUND_COLOR := Color(0.027, 0.043, 0.078)
const FIELD_COLOR := Color(0.047, 0.078, 0.141)
const LINE_COLOR := Color(0.114, 0.196, 0.322)
const LEFT_COLOR := Color(0.22, 0.91, 0.83)
const RIGHT_COLOR := Color(1.0, 0.62, 0.26)

func _draw() -> void:
    draw_rect(Rect2(0.0, 0.0, WIDTH, HEIGHT), BACKGROUND_COLOR)
    var frame := Rect2(16.0, 16.0, WIDTH - 32.0, HEIGHT - 32.0)
    draw_rect(frame, FIELD_COLOR)
    draw_rect(frame, LINE_COLOR, false, 4.0)
    draw_arc(Vector2(WIDTH / 2.0, HEIGHT / 2.0), 210.0, 0.0, TAU, 80, LINE_COLOR, 3.0)
    var dash_y := 30.0
    while dash_y < HEIGHT - 30.0:
        draw_rect(Rect2(WIDTH / 2.0 - 2.0, dash_y, 4.0, 18.0), LINE_COLOR)
        dash_y += 32.0
    draw_paddle(Vector2(112.0, 250.0), LEFT_COLOR)
    draw_paddle(Vector2(1040.0, 398.0), RIGHT_COLOR)
    draw_ball(Vector2(904.0, 468.0))

func draw_paddle(paddle_position: Vector2, color: Color) -> void:
    var body := Rect2(paddle_position - Vector2(8.0, 48.0), Vector2(16.0, 96.0))
    draw_rect(Rect2(body.position - Vector2(3.0, 3.0), body.size + Vector2(6.0, 6.0)), Color(color, 0.15))
    draw_rect(body, color)
    draw_rect(Rect2(body.position + Vector2(4.0, 8.0), Vector2(8.0, 80.0)), color.lightened(0.45))

func draw_ball(ball_position: Vector2) -> void:
    draw_circle(ball_position, 19.0, Color(1.0, 1.0, 1.0, 0.05))
    draw_circle(ball_position, 14.0, Color(1.0, 1.0, 1.0, 0.12))
    draw_circle(ball_position, 10.0, Color(1.0, 1.0, 1.0))
