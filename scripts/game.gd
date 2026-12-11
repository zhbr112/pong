extends Node2D

const BALL_START_SPEED := 520.0
const BALL_MAX_SPEED := 1050.0
const BALL_SPEEDUP := 1.06
const BALL_START_ANGLE := 0.55
const MAX_BOUNCE_ANGLE := 1.05
const SERVE_DELAY := 0.8

@onready var left_paddle: Paddle = $LeftPaddle
@onready var right_paddle: Paddle = $RightPaddle
@onready var ball: Ball = $Ball

var ball_speed := BALL_START_SPEED
var serve_timer := 0.0
var serve_direction := Vector2.ZERO

func _ready() -> void:
    start_serve()

func _physics_process(delta: float) -> void:
    move_paddles(delta)
    if serve_timer > 0.0:
        serve_timer -= delta
        if serve_timer <= 0.0:
            launch_ball()
        return
    move_ball(delta)

func move_paddles(delta: float) -> void:
    left_paddle.move(Input.get_axis("left_up", "left_down"), delta)

func move_ball(delta: float) -> void:
    ball.position += ball.velocity * delta
    bounce_from_walls()
    bounce_from_paddles()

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
