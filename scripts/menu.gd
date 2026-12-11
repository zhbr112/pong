extends Control

func _ready() -> void:
    $Center/Layout/PlayButton.pressed.connect(start_game.bind(false))
    $Center/Layout/TwoPlayersButton.pressed.connect(start_game.bind(true))
    $Center/Layout/QuitButton.pressed.connect(quit_game)

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
        quit_game()

func start_game(two_players: bool) -> void:
    GameState.two_players = two_players
    get_tree().change_scene_to_file("res://scenes/game.tscn")

func quit_game() -> void:
    get_tree().quit()
