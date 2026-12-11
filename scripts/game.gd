extends Node2D

const BALL_START_SPEED := 520.0
const BALL_MAX_SPEED := 1050.0
const BALL_SPEEDUP := 1.06
const BALL_START_ANGLE := 0.55
const MAX_BOUNCE_ANGLE := 1.05
const COMPUTER_SPEED := 400.0
const WIN_SCORE := 7
const SERVE_DELAY := 0.8

@onready var left_paddle: Paddle = $LeftPaddle
@onready var right_paddle: Paddle = $RightPaddle
@onready var ball: Ball = $Ball
@onready var left_score_label: Label = $UI/LeftScore
@onready var right_score_label: Label = $UI/RightScore
@onready var hint_label: Label = $UI/HintLabel
@onready var overlay: ColorRect = $UI/Overlay
@onready var message_label: Label = $UI/MessageLabel
@onready var message_hint: Label = $UI/MessageHint

var left_score := 0
var right_score := 0
var ball_speed := BALL_START_SPEED
var serve_timer := 0.0
var serve_direction := Vector2.ZERO
var is_game_over := false

func _ready() -> void:
    update_score_labels()
    update_hint()
    start_serve()

func _physics_process(delta: float) -> void:
    if is_game_over:
        return
    move_paddles(delta)
    if serve_timer > 0.0:
        serve_timer -= delta
        if serve_timer <= 0.0:
            launch_ball()
        return
    move_ball(delta)

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventKey and event.pressed and not event.echo:
        if event.keycode == KEY_R and is_game_over:
            get_tree().reload_current_scene()
        elif event.keycode == KEY_ESCAPE:
            get_tree().change_scene_to_file("res://scenes/menu.tscn")

func move_paddles(delta: float) -> void:
    left_paddle.move(Input.get_axis("left_up", "left_down"), delta)
    if GameState.two_players:
        right_paddle.move(Input.get_axis("right_up", "right_down"), delta)
    else:
        var computer_target := ball.position.y if ball.velocity.x > 0.0 else Field.CENTER.y
        right_paddle.move_towards(computer_target, COMPUTER_SPEED, delta)

func move_ball(delta: float) -> void:
    ball.position += ball.velocity * delta
    bounce_from_walls()
    bounce_from_paddles()
    check_goal()

func bounce_from_walls() -> void:
    if ball.position.y - Ball.RADIUS <= Field.PLAY_TOP and ball.velocity.y < 0.0:
        ball.position.y = Field.PLAY_TOP + Ball.RADIUS
        ball.velocity.y = -ball.velocity.y
    elif ball.position.y + Ball.RADIUS >= Field.PLAY_BOTTOM and ball.velocity.y > 0.0:
        ball.position.y = Field.PLAY_BOTTOM - Ball.RADIUS
        ball.velocity.y = -ball.velocity.y

func bounce_from_paddles() -> void:
    if ball.velocity.x < 0.0 and ball.get_rect().intersects(left_paddle.get_rect()):
        bounce_from_paddle(left_paddle, 1.0)
    elif ball.velocity.x > 0.0 and ball.get_rect().intersects(right_paddle.get_rect()):
        bounce_from_paddle(right_paddle, -1.0)

func bounce_from_paddle(paddle: Paddle, direction_x: float) -> void:
    var hit_offset := clampf((ball.position.y - paddle.position.y) / (Paddle.HEIGHT / 2.0), -1.0, 1.0)
    var bounce_angle := hit_offset * MAX_BOUNCE_ANGLE
    ball_speed = minf(ball_speed * BALL_SPEEDUP, BALL_MAX_SPEED)
    ball.velocity = Vector2(cos(bounce_angle) * direction_x, sin(bounce_angle)) * ball_speed
    if direction_x > 0.0:
        ball.position.x = paddle.position.x + Paddle.WIDTH / 2.0 + Ball.RADIUS
    else:
        ball.position.x = paddle.position.x - Paddle.WIDTH / 2.0 - Ball.RADIUS

func check_goal() -> void:
    if ball.position.x < Field.WALL - Ball.RADIUS:
        score_point(false)
    elif ball.position.x > Field.WIDTH - Field.WALL + Ball.RADIUS:
        score_point(true)

func score_point(left_player_scored: bool) -> void:
    if left_player_scored:
        left_score += 1
    else:
        right_score += 1
    update_score_labels()
    if left_score >= WIN_SCORE or right_score >= WIN_SCORE:
        finish_game()
    else:
        start_serve()

func start_serve() -> void:
    ball.position = Field.CENTER
    ball.velocity = Vector2.ZERO
    ball.visible = false
    ball_speed = BALL_START_SPEED
    var horizontal_direction := 1.0 if randf() < 0.5 else -1.0
    var start_angle := randf_range(-BALL_START_ANGLE, BALL_START_ANGLE)
    serve_direction = Vector2(cos(start_angle) * horizontal_direction, sin(start_angle))
    serve_timer = SERVE_DELAY

func launch_ball() -> void:
    ball.visible = true
    ball.velocity = serve_direction * ball_speed
    serve_timer = 0.0

func finish_game() -> void:
    is_game_over = true
    ball.velocity = Vector2.ZERO
    ball.visible = false
    if GameState.two_players:
        message_label.text = "PLAYER 1 WINS!" if left_score > right_score else "PLAYER 2 WINS!"
    else:
        message_label.text = "YOU WIN!" if left_score > right_score else "YOU LOSE!"
    message_hint.text = "R - PLAY AGAIN      ESC - MENU"
    overlay.visible = true
    message_label.visible = true
    message_hint.visible = true

func update_score_labels() -> void:
    left_score_label.text = str(left_score)
    right_score_label.text = str(right_score)

func update_hint() -> void:
    if GameState.two_players:
        hint_label.text = "W/S - LEFT PADDLE      UP/DOWN - RIGHT PADDLE      ESC - MENU"
    else:
        hint_label.text = "W/S - MOVE PADDLE      ESC - MENU"
