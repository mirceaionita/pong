extends StaticBody2D

var window_height: int
var paddle_height: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	window_height = get_viewport_rect().size.y
	paddle_height = $ColorRect.size.y
	add_to_group("paddle")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
