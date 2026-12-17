extends Sprite2D

@onready var Ball: CharacterBody2D = $Ball
@onready var ScoreLeft: Label = $ScoreLeftLabel
@onready var ScoreRight: Label = $ScoreRightLabel

@export var current_turn: GameEnums.PlayerTurn = GameEnums.PlayerTurn.LEFT
@export var games_state: GameEnums.GameState = GameEnums.GameState.SERVING

var score := [0, 0]
const PADDLE_SPEED = 500

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Ball.reset_ball()
	ScoreLeft.text = "" + String.num_int64(score[0])
	ScoreRight.text = "" + String.num_int64(++score[1])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if games_state == GameEnums.GameState.SERVING && Input.is_action_just_pressed("start_ball"):
		start_game()

func start_game():
	games_state = GameEnums.GameState.PLAYING
	Ball.start_game(current_turn)

func score_left():
	current_turn = GameEnums.PlayerTurn.LEFT
	score[0] += 1
	ScoreLeft.text = "" + String.num_int64(score[0])
	
func score_right():
	current_turn = GameEnums.PlayerTurn.RIGHT
	score[1] += 1
	ScoreRight.text = "" + String.num_int64(score[1])

func _on_score_left_body_entered(body: Node2D) -> void:
	score_left()	
	end_game()

func _on_score_right_body_entered(body: Node2D) -> void:
	score_right()
	end_game()

func end_game():
	games_state = GameEnums.GameState.SERVING
	Ball.reset_ball()
