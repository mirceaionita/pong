extends CharacterBody2D

const START_SPEED = 500.0
const ACCELERATION = 50

@onready var PlayerLeft = $"../PlayerLeft"
@onready var PlayerRight = $"../PlayerRight"
@export var max_bounce_angle: float = 60.0

var windows_size: Vector2
var current_speed: int
var direction: Vector2

func _ready():
	windows_size = get_viewport_rect().size
	
func reset_ball():
	position.x = windows_size.x / 2
	position.y = windows_size.y / 2
	velocity = Vector2(0, 0)

func start_game(current_turn: int):
	current_speed = START_SPEED
	direction.x = current_turn
	direction.y = randf_range(-0.8, 0.8)
	velocity = direction.normalized() * current_speed

func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		var collider = collision.get_collider()
		if collider.is_in_group("paddle"):
			bounce_from_paddle(collision)
		else:
			velocity = velocity.bounce(collision.get_normal())

func bounce_from_paddle(collision: KinematicCollision2D) -> void:
	var paddle = collision.get_collider()
	var paddle_height = paddle.get_node("ColorRect").size.y
	var offset = collision.get_position().y - paddle.global_position.y

	var normalized_offset = clampf(offset / (paddle_height / 2.0), -1.0, 1.0)

	var angle = normalized_offset * deg_to_rad(max_bounce_angle)
	var direction = 1.0 if velocity.x < 0 else -1.0

	velocity = Vector2(direction * cos(angle), sin(angle)) * current_speed
