extends StaticBody2D
var initial_position := 0.0
@export var speed := -100
@export var distance := -500

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initial_position = position.x


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.x < initial_position + distance:
		speed = - speed
	elif position.x > initial_position:
		speed = -speed
	position.x += speed * delta
	
