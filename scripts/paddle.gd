class_name Paddle
extends Node2D

const WIDTH := 16.0
const HEIGHT := 96.0
const PLAYER_SPEED := 620.0

@export var color := Color(0.22, 0.91, 0.83)

func _draw() -> void:
    var body := Rect2(Vector2(-WIDTH, -HEIGHT) / 2.0, Vector2(WIDTH, HEIGHT))
    draw_rect(Rect2(body.position - Vector2(3.0, 3.0), body.size + Vector2(6.0, 6.0)), Color(color, 0.16))
    draw_rect(body, color)
    draw_rect(Rect2(body.position + Vector2(4.0, 8.0), Vector2(WIDTH - 8.0, HEIGHT - 16.0)), color.lightened(0.45))

func move(direction: float, delta: float) -> void:
    position.y += direction * PLAYER_SPEED * delta
    position.y = clampf(position.y, Field.PLAY_TOP + HEIGHT / 2.0, Field.PLAY_BOTTOM - HEIGHT / 2.0)

func move_towards(target_y: float, speed: float, delta: float) -> void:
    var clamped_target := clampf(target_y, Field.PLAY_TOP + HEIGHT / 2.0, Field.PLAY_BOTTOM - HEIGHT / 2.0)
    position.y = move_toward(position.y, clamped_target, speed * delta)

func get_rect() -> Rect2:
    return Rect2(position - Vector2(WIDTH, HEIGHT) / 2.0, Vector2(WIDTH, HEIGHT))
